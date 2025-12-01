import React, { useEffect, useState } from "react";
import { useForm, usePage } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import * as XLSX from 'xlsx';
import { Link } from "@inertiajs/react";
import dayjs from 'dayjs';

interface Agent {
    id: number;
    name: string;
    email: string;
    mobile: string;
    country_code: string;
    address: string;
    country: string;
}

interface Package {
    id: number;
    agent_id: string;
    sub_agent_id: number;
    name: string;
    location: string;
    location_id: string;
    cover_photo: string;
    seat_slots: number;
    booked_slots: number;
    price: number;
    discounted_price: number;
    children_price: number;
    date_type: number;
    start_date: string;
    end_date: string;
    status: string;
    created_at: string;
    agent?: Agent;
}

interface Props {
    packages: {
        data: Package[];
        current_page: number;
        last_page: number;
        links: { url: string | null; label: string; active: boolean }[];
    };
    filters: {
        start_date?: string;
        end_date?: string;
    };
}

const PackageReport = () => {
    const { packages, filters } = usePage<Props>().props;
    const [filteredPackages] = useState(packages.data);
    const { data, setData, get } = useForm({
        start_date: filters.start_date || '',
        end_date: filters.end_date || '',
    });

    useEffect(() => {
        const timer = setTimeout(() => {
            if (window.$ && $('#package-report-table').length > 0) {
                $('#package-report-table').DataTable({
                    destroy: true,
                    responsive: true,
                });
            }
        }, 500);

        return () => {
            clearTimeout(timer);
            if (window.$ && $.fn.dataTable.isDataTable('#package-report-table')) {
                $('#package-report-table').DataTable().destroy();
            }
        };
    }, [filteredPackages]);

    const handleDateFilter = () => {
        get(route('reports.packages'));
    };

    const exportToExcel = async () => {
        try {
            // Build URL with query parameters
            const url = new URL(route('reports.packages.export'), window.location.origin);
            if (data.start_date) url.searchParams.append('start_date', data.start_date);
            if (data.end_date) url.searchParams.append('end_date', data.end_date);
            
            console.log('Export URL:', url.toString());
            
            // Fetch all packages data from the export endpoint
            const response = await fetch(url.toString());
            
            if (!response.ok) {
                throw new Error(`HTTP error! status: ${response.status}`);
            }
            
            const result = await response.json();
            
            const exportData = result.packages.map((package_data: Package) => ({
                'Package ID': package_data.id,
                'Name': package_data.name,
                'Location': package_data.location,
                'Total Slots': package_data.seat_slots,
                'Booked Slots': package_data.booked_slots,
                'Price': package_data.price,
                'Discounted Price': package_data.discounted_price,
                'Children Price': package_data.children_price,
                'Date Type': package_data.date_type === 1 ? 'Custom' : 'Fixed',
                'Start Date': dayjs(package_data.start_date).format('YYYY-MM-DD'),
                'End Date': dayjs(package_data.end_date).format('YYYY-MM-DD'),
                'Status': package_data.status,
                'Agent': package_data.agent?.name || 'N/A'
            }));

            const ws = XLSX.utils.json_to_sheet(exportData);
            const wb = XLSX.utils.book_new();
            XLSX.utils.book_append_sheet(wb, ws, 'Packages');
            XLSX.writeFile(wb, 'package_report.xlsx');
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
                                    <h2>Package Report</h2>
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
                                            <th>Package Name</th>
                                            <th>Agent</th>
                                            <th>Location</th>
                                            <th>Date Range</th>
                                            <th>Price</th>
                                            <th>Slots</th>
                                            <th>Status</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        {filteredPackages.length > 0 ? filteredPackages.map((item) => (
                                            <tr key={item.id}>
                                                <td>{item.name}</td>
                                                <td>{item.agent?.name || 'N/A'}</td>
                                                <td>{item.location}</td>
                                                <td>{dayjs(item.start_date).format('YYYY-MM-DD')} - {dayjs(item.end_date).format('YYYY-MM-DD')}</td>
                                                <td>
                                                    ₹{item.discounted_price}
                                                    {item.discounted_price < item.price && (
                                                        <small className="text-muted ms-2">
                                                            <del>₹{item.price}</del>
                                                        </small>
                                                    )}
                                                </td>
                                                <td>
                                                    {item.booked_slots}/{item.seat_slots ?? '-'}
                                                </td>
                                                <td>{item.status}</td>
                                            </tr>
                                        )) : (
                                            <tr>
                                                <td colSpan={7} className="text-center">
                                                    No packages found
                                                </td>
                                            </tr>
                                        )}
                                    </tbody>
                                </table>
                            </div>

                            {/* Simple Pagination */}
                            {packages.links.length > 1 && (
                                <nav className="mt-3">
                                    <ul className="pagination justify-content-end">
                                        {packages.links.map((link, index) => (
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

export default PackageReport;
