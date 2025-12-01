import React, { useEffect, useState } from "react";
import { useForm, usePage } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import * as XLSX from 'xlsx';
import { Link } from "@inertiajs/react";

interface User {
    id: number;
    user_id: number;
    country_code: string;
    mobile: number;
    first_name: string;
    last_name: string;
    address: string;
    country: string;
    profile_photo: string;
    created_at: string;
}

interface Props {
    users: {
        data: User[];
        current_page: number;
        last_page: number;
        links: { url: string | null; label: string; active: boolean }[];
    };
    filters: {
        start_date?: string;
        end_date?: string;
    };
}

const UserReport = () => {
    const { users, filters } = usePage<Props>().props;
    const [filteredUsers] = useState(users.data);
    const { data, setData, get } = useForm({
        start_date: filters.start_date || '',
        end_date: filters.end_date || '',
    });

    useEffect(() => {
        const timer = setTimeout(() => {
            if (window.$ && $('#user-report-table').length > 0) {
                $('#user-report-table').DataTable({
                    destroy: true,
                    responsive: true,
                });
            }
        }, 500);

        return () => {
            clearTimeout(timer);
            if (window.$ && $.fn.dataTable.isDataTable('#user-report-table')) {
                $('#user-report-table').DataTable().destroy();
            }
        };
    }, [filteredUsers]);

    const handleDateFilter = () => {
        get(route('reports.users'));
    };

    const exportToExcel = async () => {
        try {
            // Build URL with query parameters
            const url = new URL(route('reports.users.export'), window.location.origin);
            if (data.start_date) url.searchParams.append('start_date', data.start_date);
            if (data.end_date) url.searchParams.append('end_date', data.end_date);

            console.log('Export URL:', url.toString());

            // Fetch all users data from the export endpoint
            const response = await fetch(url.toString());

            if (!response.ok) {
                throw new Error(`HTTP error! status: ${response.status}`);
            }

            const result = await response.json();

            const exportData = result.users.map((user: User) => ({
                'Customer ID': user.id,
                'Name': `${user.first_name} ${user.last_name}`,
                'Mobile': `${user.country_code} ${user.mobile}`,
                'Address': user.address,
                'Country': user.country,
                'Joined Date': new Date(user.created_at).toLocaleDateString()
            }));

            const ws = XLSX.utils.json_to_sheet(exportData);
            const wb = XLSX.utils.book_new();
            XLSX.utils.book_append_sheet(wb, ws, 'Users');
            XLSX.writeFile(wb, 'user_report.xlsx');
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
                                    <h2>User Report</h2>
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
                                            <th>Name</th>
                                            <th>Contact</th>
                                            <th>Address</th>
                                            <th>Country</th>
                                            <th>Join Date</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        {filteredUsers.length > 0 ? filteredUsers.map((item) => (
                                            <tr key={item.id}>
                                                <td>{item.first_name} {item.last_name}</td>
                                                <td>{item.country_code} {item.mobile}</td>
                                                <td>{item.address}</td>
                                                <td>{item.country}</td>
                                                <td>{new Date(item.created_at).toLocaleDateString()}</td>
                                            </tr>
                                        )) : (
                                            <tr>
                                                <td colSpan={5} className="text-center">
                                                    No users found
                                                </td>
                                            </tr>
                                        )}
                                    </tbody>
                                </table>
                            </div>

                            {/* Simple Pagination */}
                            {users.links.length > 1 && (
                                <nav className="mt-3">
                                    <ul className="pagination justify-content-end">
                                        {users.links.map((link, index) => (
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

export default UserReport;
