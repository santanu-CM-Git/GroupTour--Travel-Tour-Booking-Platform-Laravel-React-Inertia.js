import { usePage, Link, router } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import React, { useEffect } from "react";
import Swal from 'sweetalert2';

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
}

interface User {
    id: number;
    user_id : number;
    country_code: string;
    mobile : string;
    first_name: string;
    last_name: string;
    address: string;
    lat: number;
    long: number;
    country: string;
    profile_photo: string;
    created_at: string;
    formattedDate: string;
    deleted_at?: string | null;
    bookings: Booking[];
}

const UserDetails = () => {
    const { customer, flash } = usePage().props as {
        customer?: User;
        flash?: {
            success?: string;
            error?: string;
        };
    };

    // Show flash messages
    useEffect(() => {
        if (flash?.success) {
            Swal.fire({
                title: "Success!",
                text: flash.success,
                icon: "success",
                confirmButtonColor: "#4CAF50"
            });
        }
        if (flash?.error) {
            Swal.fire({
                title: "Error!",
                text: flash.error,
                icon: "error",
                confirmButtonColor: "#d33"
            });
        }
    }, [flash]);

    const handleDeactivate = () => {
        Swal.fire({
            title: 'Are you sure?',
            text: `Do you want to deactivate ${customer?.first_name} ${customer?.last_name}? This action will prevent the user from accessing their account.`,
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#d33',
            cancelButtonColor: '#3085d6',
            confirmButtonText: 'Yes, deactivate!',
            cancelButtonText: 'Cancel'
        }).then((result) => {
            if (result.isConfirmed) {
                router.post(route('customer.deactivate', { id: customer?.id }));
            }
        });
    };

    const handleActivate = () => {
        Swal.fire({
            title: 'Are you sure?',
            text: `Do you want to activate ${customer?.first_name} ${customer?.last_name}?`,
            icon: 'question',
            showCancelButton: true,
            confirmButtonColor: '#4CAF50',
            cancelButtonColor: '#3085d6',
            confirmButtonText: 'Yes, activate!',
            cancelButtonText: 'Cancel'
        }).then((result) => {
            if (result.isConfirmed) {
                router.post(route('customer.activate', { id: customer?.id }));
            }
        });
    };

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
                                        <li className="breadcrumb-item" aria-current="page">User Details</li>
                                    </ul>
                                </div>
                                <div className="col-md-12">
                                    <div className="page-header-title d-flex justify-content-between align-items-center">
                                        <h2 className="mb-0">User Details</h2>
                                        {customer && !customer.deleted_at && (
                                            <button
                                                onClick={handleDeactivate}
                                                className="btn btn-danger"
                                            >
                                                <i className="fas fa-ban me-2"></i>
                                                Deactivate Account
                                            </button>
                                        )}
                                        {customer && customer.deleted_at && (
                                            <button
                                                onClick={handleActivate}
                                                className="btn btn-success"
                                            >
                                                <i className="fas fa-check me-2"></i>
                                                Activate Account
                                            </button>
                                        )}
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    {/* User Profile Section */}
                    <div className="row">
                        {/* Profile Card */}
                        <div className="col-md-4">
                            <div className="card">
                                <div className="card-body text-center">
                                    <div className="position-relative d-inline-block mb-3">
                                        {customer?.profile_photo ? (
                                            <img
                                                src={`${import.meta.env.VITE_ASSET_URL}/storage/${customer.profile_photo}`}
                                                alt={`${customer.first_name} ${customer.last_name}`}
                                                className="img-fluid rounded-circle"
                                                style={{ width: '150px', height: '150px', objectFit: 'cover' }}
                                            />
                                        ) : (
                                            <div className="bg-light rounded-circle d-flex align-items-center justify-content-center"
                                                style={{ width: '150px', height: '150px' }}>
                                                <i className="fas fa-user fa-4x text-secondary"></i>
                                            </div>
                                        )}
                                    </div>
                                    <h4 className="mb-1">{customer?.first_name} {customer?.last_name}</h4>
                                    <p className="text-muted mb-3">{customer?.country}</p>
                                </div>
                            </div>
                        </div>

                        {/* User Information */}
                        <div className="col-md-8">
                            <div className="card">
                                <div className="card-header">
                                    <h5 className="card-title mb-0">User Information</h5>
                                </div>
                                <div className="card-body">
                                    <div className="row g-3">
                                        <div className="col-sm-6">
                                            <div className="border rounded p-3">
                                                <small className="text-muted d-block">Country Code</small>
                                                <div>{customer?.country_code || 'Not Available'}</div>
                                            </div>
                                        </div>
                                        <div className="col-sm-6">
                                            <div className="border rounded p-3">
                                                <small className="text-muted d-block">Mobile</small>
                                                <div>{customer?.mobile}</div>
                                            </div>
                                        </div>

                                        <div className="col-sm-6">
                                            <div className="border rounded p-3">
                                                <small className="text-muted d-block">User ID</small>
                                                <div>{customer?.user_id || 'Not Available'}</div>
                                            </div>
                                        </div>

                                        <div className="col-sm-6">
                                            <div className="border rounded p-3">
                                                <small className="text-muted d-block">Country</small>
                                                <div>{customer?.country || 'Not Available'}</div>
                                            </div>
                                        </div>

                                        <div className="col-12">
                                            <div className="border rounded p-3">
                                                <small className="text-muted d-block">Address</small>
                                                <div>{customer?.address || 'Not Available'}</div>
                                            </div>
                                        </div>

                                        <div className="col-12">
                                            <div className="border rounded p-3">
                                                <small className="text-muted d-block">Location</small>
                                                <div>Latitude: {customer?.lat || 'N/A'}, Longitude: {customer?.long || 'N/A'}</div>
                                            </div>
                                        </div>

                                        <div className="col-12">
                                            <div className="border rounded p-3">
                                                <small className="text-muted d-block">Member Since</small>
                                                <div>{customer?.formattedDate || 'Not Available'}</div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    {/* Booking History Section */}
                    <div className="row mt-4">
                        <div className="col-12">
                            <div className="card">
                                <div className="card-header">
                                    <h5 className="card-title mb-0">Booking History</h5>
                                </div>
                                <div className="card-body">
                                    {customer?.bookings && customer.bookings.length > 0 ? (
                                        <div className="table-responsive">
                                            <table className="table table-hover">
                                                <thead>
                                                    <tr>
                                                        <th>Paymnet Date</th>
                                                        <th>Transaction No</th>
                                                        <th>Start Date</th>
                                                        <th>End Date</th>
                                                        <th>Guests</th>
                                                        <th>Amount</th>
                                                        <th>Payment Status</th>
                                                        <th>Booking Status</th>
                                                        {/* <th>Action</th> */}
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    {customer.bookings.map((booking) => (
                                                        <tr key={booking.id}>
                                                            <td>{new Date(booking.created_at).toLocaleDateString()}</td>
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
                                                            {/* <td>
                                                                <Link
                                                                    href={`/admin/booking/${booking.id}`}
                                                                    className="btn btn-sm btn-primary"
                                                                >
                                                                    View Details
                                                                </Link>
                                                            </td> */}
                                                        </tr>
                                                    ))}
                                                </tbody>
                                            </table>
                                        </div>
                                    ) : (
                                        <div className="text-center py-5">
                                            <i className="fas fa-calendar-times fa-3x text-muted mb-3"></i>
                                            <h5>No Bookings Found</h5>
                                            <p className="text-muted mb-0">This user hasn't made any bookings yet.</p>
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

export default UserDetails;
