import React, { useEffect, useState } from "react";
import { useForm, usePage } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import * as XLSX from 'xlsx';
import { Link } from "@inertiajs/react";
import dayjs from 'dayjs';

interface Customer {
    id: number;
    first_name: string;
    last_name: string;
    country_code: string;
    mobile: string;
    country: string;
}

interface Booking {
    id: number;
    transaction_no: string;
}

interface Transaction {
    id: number;
    customer_id: number;
    agent_id: number;
    booking_id: number;
    purpose: string;
    type: string;
    amount: number;
    created_at: string;
    customer?: Customer;
    booking?: Booking;
}

interface Props {
    transactions: {
        data: Transaction[];
        current_page: number;
        last_page: number;
        links: { url: string | null; label: string; active: boolean }[];
    };
    filters: {
        start_date?: string;
        end_date?: string;
    };
}

const TransactionReport = () => {
    const { transactions, filters } = usePage<Props>().props;
    const [filteredTransactions] = useState(transactions.data);
    const { data, setData, get } = useForm({
        start_date: filters.start_date || '',
        end_date: filters.end_date || '',
    });

    useEffect(() => {
        const timer = setTimeout(() => {
            if (window.$ && $('#transaction-report-table').length > 0) {
                $('#transaction-report-table').DataTable({
                    destroy: true,
                    responsive: true,
                });
            }
        }, 500);

        return () => {
            clearTimeout(timer);
            if (window.$ && $.fn.dataTable.isDataTable('#transaction-report-table')) {
                $('#transaction-report-table').DataTable().destroy();
            }
        };
    }, [filteredTransactions]);

    const handleDateFilter = () => {
        get(route('reports.transactions'));
    };

    const exportToExcel = async () => {
        try {
            // Build URL with query parameters
            const url = new URL(route('reports.transactions.export'), window.location.origin);
            if (data.start_date) url.searchParams.append('start_date', data.start_date);
            if (data.end_date) url.searchParams.append('end_date', data.end_date);
            
            console.log('Export URL:', url.toString());
            
            // Fetch all transactions data from the export endpoint
            const response = await fetch(url.toString());
            
            if (!response.ok) {
                throw new Error(`HTTP error! status: ${response.status}`);
            }
            
            const result = await response.json();
            
            const exportData = result.transactions.map((transaction: Transaction) => ({
                'Transaction ID': transaction.id,
                'Booking No': transaction.booking?.transaction_no || 'N/A',
                'Customer Name': transaction.customer ? `${transaction.customer.first_name} ${transaction.customer.last_name}` : 'N/A',
                'Purpose': transaction.purpose,
                'Type': transaction.type,
                'Amount': transaction.amount,
                'Transaction Date': dayjs(transaction.created_at).format('DD MMM YYYY, hh:mm A')
            }));

            const ws = XLSX.utils.json_to_sheet(exportData);
            const wb = XLSX.utils.book_new();
            XLSX.utils.book_append_sheet(wb, ws, 'Transactions');
            XLSX.writeFile(wb, 'transaction_report.xlsx');
        } catch (error) {
            console.error('Error exporting data:', error);
            alert('Error exporting data. Please try again.');
        }
    };

    return (
        <Layout>
            <section className="pc-container">
                <div className="pc-content">
                    {/* Simple Breadcrumb */}
                    <div className="page-header">
                        <div className="page-block">
                            <div className="row">
                                <div className="col-12">
                                    <h2>Transaction Report</h2>
                                </div>
                            </div>
                        </div>
                    </div>

                    {/* Simple Filter */}
                    <div className="card mb-4">
                        <div className="card-body">
                            <div className="row g-3">
                                <div className="col-md-4">
                                    <input
                                        type="date"
                                        className="form-control"
                                        value={data.start_date}
                                        onChange={(e) => setData('start_date', e.target.value)}
                                        placeholder="Start Date"
                                    />
                                </div>
                                <div className="col-md-4">
                                    <input
                                        type="date"
                                        className="form-control"
                                        value={data.end_date}
                                        onChange={(e) => setData('end_date', e.target.value)}
                                        placeholder="End Date"
                                    />
                                </div>
                                <div className="col-md-4">
                                    <button className="btn btn-primary me-2" onClick={handleDateFilter}>
                                        Filter
                                    </button>
                                    <button className="btn btn-secondary" onClick={exportToExcel}>
                                        Export
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>

                    {/* Simple Table */}
                    <div className="card">
                        <div className="card-body">
                            <div className="table-responsive">
                                <table className="table">
                                    <thead>
                                        <tr>
                                            <th>Date</th>
                                            <th>Transaction ID</th>
                                            <th>Customer</th>
                                            <th>Purpose</th>
                                            <th>Type</th>
                                            <th>Amount</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        {filteredTransactions.length > 0 ? filteredTransactions.map((item) => (
                                            <tr key={item.id}>
                                                <td>{dayjs(item.created_at).format('DD/MM/YYYY')}</td>
                                                <td>{item.id}</td>
                                                <td>
                                                    {item.customer
                                                        ? `${item.customer.first_name} ${item.customer.last_name}`
                                                        : 'N/A'
                                                    }
                                                </td>
                                                <td>{item.purpose}</td>
                                                <td>
                                                    <span className={item.type === 'credit' ? 'text-success' : 'text-danger'}>
                                                        {item.type}
                                                    </span>
                                                </td>
                                                <td>
                                                    <span className={item.type === 'credit' ? 'text-success' : 'text-danger'}>
                                                        ₹{item.amount}
                                                    </span>
                                                </td>
                                            </tr>
                                        )) : (
                                            <tr>
                                                <td colSpan={6} className="text-center">
                                                    No transactions found
                                                </td>
                                            </tr>
                                        )}
                                    </tbody>
                                </table>
                            </div>

                            {/* Simple Pagination */}
                            {transactions.links.length > 1 && (
                                <nav className="mt-3">
                                    <ul className="pagination justify-content-end">
                                        {transactions.links.map((link, index) => (
                                            <li
                                                key={index}
                                                className={`page-item ${link.active ? 'active' : ''} ${!link.url ? 'disabled' : ''}`}
                                            >
                                                <Link
                                                    className="page-link"
                                                    href={link.url || '#'}
                                                    dangerouslySetInnerHTML={{ __html: link.label }}
                                                />
                                            </li>
                                        ))}
                                    </ul>
                                </nav>
                            )}
                        </div>
                    </div>
                </div>
            </section>
        </Layout>
    );
};

export default TransactionReport;


