import React, { useEffect, useState } from "react";
import { useForm, usePage } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import * as XLSX from 'xlsx';
import { Link } from "@inertiajs/react";

interface Agent {
    id: number;
    user_id: number;
    country_code: string;
    mobile: number;
    name: string;
    address: string;
    country: string;
    created_at: string;
}

interface Props {
    agents: {
        data: Agent[];
        current_page: number;
        last_page: number;
        links: { url: string | null; label: string; active: boolean }[];
    };
    filters: {
        start_date?: string;
        end_date?: string;
    };
}

const AgentReport = () => {
    const { agents, filters } = usePage<Props>().props;
    const [filteredAgents] = useState(agents.data);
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
    }, [filteredAgents]);

    const handleDateFilter = () => {
        get(route('reports.agents'));
    };

    const exportToExcel = async () => {
        try {
            // Build URL with query parameters
            const url = new URL(route('reports.agents.export'), window.location.origin);
            if (data.start_date) url.searchParams.append('start_date', data.start_date);
            if (data.end_date) url.searchParams.append('end_date', data.end_date);
            
            console.log('Export URL:', url.toString());
            
            // Fetch all agents data from the export endpoint
            const response = await fetch(url.toString());
            
            if (!response.ok) {
                throw new Error(`HTTP error! status: ${response.status}`);
            }
            
            const result = await response.json();

            const exportData = result.agents.map((agent: Agent) => ({
                'Agent ID': agent.id,
                'Name': agent.name,
                'Mobile': `${agent.country_code} ${agent.mobile}`,
                'Address': agent.address,
                'Country': agent.country,
                'Joined Date': new Date(agent.created_at).toLocaleDateString()
            }));

            const ws = XLSX.utils.json_to_sheet(exportData);
            const wb = XLSX.utils.book_new();
            XLSX.utils.book_append_sheet(wb, ws, 'Agents');
            XLSX.writeFile(wb, 'agents_report.xlsx');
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
                                    <h2>Agent Report</h2>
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
                                        {filteredAgents.length > 0 ? filteredAgents.map((item) => (
                                            <tr key={item.id}>
                                                <td>{item.name}</td>
                                                <td>{item.country_code} {item.mobile}</td>
                                                <td>{item.address}</td>
                                                <td>{item.country}</td>
                                                <td>{new Date(item.created_at).toLocaleDateString()}</td>
                                            </tr>
                                        )) : (
                                            <tr>
                                                <td colSpan={5} className="text-center">
                                                    No agents found
                                                </td>
                                            </tr>
                                        )}
                                    </tbody>
                                </table>
                            </div>

                            {/* Simple Pagination */}
                            {agents.links.length > 1 && (
                                <nav className="mt-3">
                                    <ul className="pagination justify-content-end">
                                        {agents.links.map((link, index) => (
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

export default AgentReport;
