import { usePage, Link } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import React from "react";

interface Customer {
    id:number;
    first_name: string;
    last_name: string;
    country_code: string;
    mobile : string;
}

interface Booking {
    id: number;
    start_date: string;
    end_date: string;
    adult: number;
    children: number;
    final_amount : number
    transaction_no : string;
    payment_status: string;
    status:string;
    refund_amount: number;
    created_at: string;
    customer: Customer;
}

interface Package {
    id: number;
    agent_id : number;
    sub_agent_id : number;
    name: string;
    location : string;
    location_id: number;
    description: string;
    cover_photo: string;
    seat_slots: number;
    booked_slots: number;
    price: number;
    discounted_price: number;
    children_price: number;
    date_type: number;
    start_date: string;
    end_date : string;
    formatedsdate: string;
    formatededate: string;
    document : string;
    package_inclusion : string;
    package_exclusion : string;
    status	: string;
    agent?: {
        id: number;
        name?: string;
    };
    bookings?: Booking[];
}

const PackageDetails = () => {
    const { data } = usePage().props as {
        data?: Package;
    };
console.log(data);
// return
    return (
        <Layout>
            <section className="pc-container">
                <div className="pc-content">
                    {/* Breadcrumb */}
                    <div className="page-header">
                        <div className="page-block">
                            <div className="row align-items-center">
                                <div className="col-md-12">
                                    <ul className="breadcrumb">
                                        <li className="breadcrumb-item">
                                            <Link href="#">Home</Link>
                                        </li>
                                        <li className="breadcrumb-item" aria-current="page">Package Details</li>
                                    </ul>
                                </div>
                                <div className="col-md-12">
                                    <div className="page-header-title">
                                        <h2 className="mb-0">Package Details</h2>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    {/* Main Content */}
                    <div className="row">
                        <div className="col-sm-12">
                            <div className="card">
                                <div className="card-header">
                                    <h5 className="card-title mb-0">Package Information</h5>
                                </div>
                                <div className="card-body">
                                    <div className="row">
                                        {/* Package Image and Basic Info */}
                                        <div className="col-md-4 text-center mb-4">
                                            {data?.cover_photo ? (
                                                <img
                                                    src={`${import.meta.env.VITE_ASSET_URL}/storage/${data.cover_photo}`}
                                                    alt={data.name}
                                                    className="img-fluid rounded shadow-sm mb-3"
                                                    style={{ maxHeight: '250px', objectFit: 'cover' }}
                                                />
                                            ) : (
                                                <div className="bg-light rounded d-flex align-items-center justify-content-center" style={{ height: '250px' }}>
                                                    <i className="fas fa-image fa-4x text-secondary"></i>
                                                </div>
                                            )}
                                            <h4 className="text-primary mb-2">{data?.name}</h4>
                                            <p className="text-muted">
                                                <i className="fas fa-map-marker-alt me-2"></i>
                                                {data?.location}
                                            </p>
                                        </div>

                                        {/* Package Details */}
                                        <div className="col-md-8">
                                            <div className="row g-3">
                                                <div className="col-sm-6">
                                                    <div className="border rounded p-3 h-100 bg-light">
                                                        <h6 className="text-primary mb-2">Price Details</h6>
                                                        <div className="d-flex justify-content-between mb-2">
                                                            <span>Adult Price:</span>
                                                            <strong>₹{data?.discounted_price}</strong>
                                                        </div>
                                                        <div className="d-flex justify-content-between">
                                                            <span>Children Price:</span>
                                                            <strong>₹{data?.children_price}</strong>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div className="col-sm-6">
                                                    <div className="border rounded p-3 h-100 bg-light">
                                                        <h6 className="text-primary mb-2">Availability</h6>
                                                        <div className="d-flex justify-content-between mb-2">
                                                            <span>Total Seats:</span>
                                                            <strong>{data?.seat_slots}</strong>
                                                        </div>
                                                        <div className="d-flex justify-content-between">
                                                            <span>Booked Seats:</span>
                                                            <strong>{data?.booked_slots}</strong>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div className="col-12">
                                                    <div className="border rounded p-3 bg-light">
                                                        <h6 className="text-primary mb-2">Tour Schedule</h6>
                                                        <div className="row">
                                                            <div className="col-sm-6">
                                                                <div className="mb-2">
                                                                    <i className="far fa-calendar-alt me-2"></i>
                                                                    Start: {data?.formatedsdate}
                                                                </div>
                                                            </div>
                                                            <div className="col-sm-6">
                                                                <div className="mb-2">
                                                                    <i className="far fa-calendar-check me-2"></i>
                                                                    End: {data?.formatededate}
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div className="col-12">
                                                    <div className="border rounded p-3 bg-light">
                                                        <h6 className="text-primary mb-2">Description</h6>
                                                        <p className="mb-0">{data?.description}</p>
                                                    </div>
                                                </div>

                                                <div className="col-md-6">
                                                    <div className="border rounded p-3 h-100 bg-light">
                                                        <h6 className="text-primary mb-2">Package Inclusion</h6>
                                                        <p className="mb-0">{data?.package_inclusion}</p>
                                                    </div>
                                                </div>

                                                <div className="col-md-6">
                                                    <div className="border rounded p-3 h-100 bg-light">
                                                        <h6 className="text-primary mb-2">Package Exclusion</h6>
                                                        <p className="mb-0">{data?.package_exclusion}</p>
                                                    </div>
                                                </div>

                                                <div className="col-12">
                                                    <div className="border rounded p-3 bg-light">
                                                        <h6 className="text-primary mb-2">Required Documents</h6>
                                                        <p className="mb-0">{data?.document}</p>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    {/* Bookings Section */}
                    <div className="row mt-4">
                        <div className="col-12">
                            <div className="card">
                                <div className="card-header">
                                    <h5 className="card-title mb-0">Package Bookings</h5>
                                </div>
                                <div className="card-body">
                                    {data?.bookings && data.bookings.length > 0 ? (
                                        <div className="table-responsive">
                                            <table className="table table-hover">
                                                <thead>
                                                    <tr>
                                                        <th>Customer</th>
                                                        <th>Transaction No</th>
                                                        <th>Start Date</th>
                                                        <th>End Date</th>
                                                        <th>Guests</th>
                                                        <th>Amount</th>
                                                        <th>Payment Status</th>
                                                        <th>Booking Status</th>
                                                        <th>Refund Amount</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    {data.bookings.map((booking) => (
                                                        <tr key={booking.id}>
                                                            <td>{booking.customer.first_name} {booking.customer.last_name}</td>
                                                            <td>{booking.transaction_no}</td>
                                                            <td>{new Date(booking.start_date).toLocaleDateString()}</td>
                                                            <td>{new Date(booking.end_date).toLocaleDateString()}</td>
                                                            <td>
                                                                Adult: {booking.adult}<br/>
                                                                Children: {booking.children}
                                                            </td>
                                                            <td>₹{booking.final_amount}</td>
                                                            <td>
                                                                <span className={`badge ${
                                                                    booking.payment_status === 'completed' ? 'bg-success' :
                                                                    booking.payment_status === 'pending' ? 'bg-warning' :
                                                                    'bg-danger'
                                                                }`}>
                                                                    {booking.payment_status}
                                                                </span>
                                                            </td>
                                                            <td>
                                                                <span className={`badge ${
                                                                    booking.status === 'completed' ? 'bg-success' :
                                                                    booking.status === 'pending' ? 'bg-warning' :
                                                                    booking.status === 'cancelled' ? 'bg-danger' :
                                                                    'bg-secondary'
                                                                }`}>
                                                                    {booking.status}
                                                                </span>
                                                            </td>
                                                            <td>₹{booking.refund_amount || 0}</td>
                                                        </tr>
                                                    ))}
                                                </tbody>
                                            </table>
                                        </div>
                                    ) : (
                                        <div className="text-center py-5">
                                            <i className="fas fa-calendar-times fa-3x text-muted mb-3"></i>
                                            <h5>No Bookings Found</h5>
                                            <p className="text-muted mb-0">This package hasn't received any bookings yet.</p>
                                        </div>
                                    )}
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </Layout>
    );
};

export default PackageDetails;
