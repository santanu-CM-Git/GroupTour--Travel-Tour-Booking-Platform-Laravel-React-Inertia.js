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

interface Package {
    id: number;
    name: string;
    cover_photo: string;
}

interface Booking {
    id: number;
    customer_id: number;
    agent_id: number;
    package_id: number;
    start_date: string;
    end_date: string;
    adult: number;
    children: number;
    amount: number;
    final_amount: number;
    transaction_no: string;
    payment_status: string;
    paid_amount: number;
    status: string;
    refund_amount: number;
    created_at: string;
    customer?: Customer;
    package?: Package;
}

interface Props {
    bookings: {
        data: Booking[];
        current_page: number;
        last_page: number;
        links: { url: string | null; label: string; active: boolean }[];
    };
    filters: {
        start_date?: string;
        end_date?: string;
    };
}

const BookingReport = () => {
    const { bookings, filters } = usePage<Props>().props;
    const [filteredBookings] = useState(bookings.data);
    const { data, setData, get } = useForm({
        start_date: filters.start_date || '',
        end_date: filters.end_date || '',
    });

    useEffect(() => {
        const timer = setTimeout(() => {
            if (window.$ && $('#booking-report-table').length > 0) {
                $('#booking-report-table').DataTable({
                    destroy: true,
                    responsive: true,
                });
            }
        }, 500);

        return () => {
            clearTimeout(timer);
            if (window.$ && $.fn.dataTable.isDataTable('#booking-report-table')) {
                $('#booking-report-table').DataTable().destroy();
            }
        };
    }, [filteredBookings]);

    const handleDateFilter = () => {
        get(route('reports.bookings'));
    };

    const exportToExcel = async () => {
        try {
            // Build URL with query parameters
            const url = new URL(route('reports.bookings.export'), window.location.origin);
            if (data.start_date) url.searchParams.append('start_date', data.start_date);
            if (data.end_date) url.searchParams.append('end_date', data.end_date);

            console.log('Export URL:', url.toString());

            // Fetch all bookings data from the export endpoint
            const response = await fetch(url.toString());

            if (!response.ok) {
                throw new Error(`HTTP error! status: ${response.status}`);
            }

            const result = await response.json();

            const exportData = result.bookings.map((booking: Booking) => ({
                'Booking ID': booking.id,
                'Transaction No': booking.transaction_no,
                'Customer Name': `${booking.customer?.first_name} ${booking.customer?.last_name}`,
                'Package Name': booking.package?.name,
                'Start Date': booking.start_date,
                'End Date': booking.end_date,
                'Adults': booking.adult,
                'Children': booking.children,
                'Amount': booking.amount,
                'Final Amount': booking.final_amount,
                'Paid Amount': booking.paid_amount,
                'Payment Status': booking.payment_status,
                'Booking Status': booking.status,
                'Refund Amount': booking.refund_amount,
                'Booking Date': dayjs(booking.created_at).format('DD MMM YYYY')
            }));

            const ws = XLSX.utils.json_to_sheet(exportData);
            const wb = XLSX.utils.book_new();
            XLSX.utils.book_append_sheet(wb, ws, 'Bookings');
            XLSX.writeFile(wb, 'booking_report.xlsx');
        } catch (error) {
            console.error('Error exporting data:', error);
            alert('Error exporting data. Please try again.');
        }
    };

    return (
        <Layout>
            <section className="pc-container">
                <div className="pc-content">
                    {/* Simple Header */}
                    <div className="page-header">
                        <div className="page-block">
                            <div className="row">
                                <div className="col-12">
                                    <h2>Booking Report</h2>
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
                                            <th>Booking ID</th>
                                            <th>Customer</th>
                                            <th>Package</th>
                                            <th>Tour Period</th>
                                            <th>Guests</th>
                                            <th>Amount</th>
                                            <th>Payment Status</th>
                                            <th>Status</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        {filteredBookings.length > 0 ? filteredBookings.map((item) => (
                                            <tr key={item.id}>
                                                <td>{dayjs(item.created_at).format('DD/MM/YYYY')}</td>
                                                <td>{item.transaction_no}</td>
                                                <td>{item.customer ? `${item.customer.first_name} ${item.customer.last_name}` : 'N/A'}</td>
                                                <td>{item.package?.name || 'N/A'}</td>
                                                <td>{item.start_date} - {item.end_date}</td>
                                                <td>{item.adult + item.children}</td>
                                                <td>
                                                    ₹{item.final_amount}
                                                    <br />
                                                    {item.payment_status === 'partial' ? '<small className="ms-2">₹{item.paid_amount} paid</small>' : '' }
                                                </td>
                                                <td>
                                                    {item.payment_status}
                                                </td>
                                                <td>{item.status}</td>
                                            </tr>
                                        )) : (
                                            <tr>
                                                <td colSpan={8} className="text-center">
                                                    No bookings found
                                                </td>
                                            </tr>
                                        )}
                                    </tbody>
                                </table>
                            </div>

                            {/* Simple Pagination */}
                            {bookings.links.length > 1 && (
                                <nav className="mt-3">
                                    <ul className="pagination justify-content-end">
                                        {bookings.links.map((link, index) => (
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

export default BookingReport;


