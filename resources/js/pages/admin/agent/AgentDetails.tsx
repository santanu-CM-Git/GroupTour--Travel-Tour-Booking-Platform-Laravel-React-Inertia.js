import { usePage, Link, router } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import React, { useEffect } from "react";
import Swal from 'sweetalert2';

interface UserType {
    id: number;
    name: string;
}

interface AgentUserType {
    id: number;
    user_type: UserType;
}
interface Customer {
    id: number;
    first_name: string;
    last_name: string;
    mobile: string;
    country_code: string;
    profile_photo?: string;
}

interface Reviews {
    id:number;
    star:string;
    message:string;
    customer:Customer;
}

interface Agent {
    id: number;
    name: string;
    mobile: number;
    tag_line: string;
    address: string;
    profile_photo: string;
    lat: number;
    long: number;
    email: string;
    website_url: string;
    google_profile: string;
    fb_profile: string;
    cover_photo: string;
    parent_id: number;
    created_at: string;
    formattedDate: string;
    updated_at: string;
    deleted_at?: string | null;
    country_code?: string;
    country?: string;
    children?: Agent[];
    user_type?: AgentUserType[];
    reviews?: Reviews[];
    review_count?: number;
    total_review?: number;
}

const AgentDetails = () => {
    const { agent, flash } = usePage().props as {
        agent?: Agent;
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
            text: `Do you want to deactivate ${agent?.name}? This action will prevent the agent from accessing their account.`,
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#d33',
            cancelButtonColor: '#3085d6',
            confirmButtonText: 'Yes, deactivate!',
            cancelButtonText: 'Cancel'
        }).then((result) => {
            if (result.isConfirmed) {
                router.post(route('agent.deactivate', { id: agent?.id }));
            }
        });
    };

    const handleActivate = () => {
        Swal.fire({
            title: 'Are you sure?',
            text: `Do you want to activate ${agent?.name}?`,
            icon: 'question',
            showCancelButton: true,
            confirmButtonColor: '#4CAF50',
            cancelButtonColor: '#3085d6',
            confirmButtonText: 'Yes, activate!',
            cancelButtonText: 'Cancel'
        }).then((result) => {
            if (result.isConfirmed) {
                router.post(route('agent.activate', { id: agent?.id }));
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
                                        <li className="breadcrumb-item" aria-current="page">Agent Details</li>
                                    </ul>
                                </div>
                                <div className="col-md-12">
                                    <div className="page-header-title d-flex justify-content-between align-items-center">
                                        <h2 className="mb-0">Agent Details</h2>
                                        {agent && !agent.deleted_at && (
                                            <button
                                                onClick={handleDeactivate}
                                                className="btn btn-danger"
                                            >
                                                <i className="fas fa-ban me-2"></i>
                                                Deactivate Account
                                            </button>
                                        )}
                                        {agent && agent.deleted_at && (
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

                    {/* Agent Profile Card */}
                    <div className="row">
                        <div className="col-md-4">
                            <div className="card">
                                <div className="card-body text-center">
                                    <div className="position-relative d-inline-block mb-3">
                                        {agent?.profile_photo ? (
                                            <img
                                                src={`${import.meta.env.VITE_ASSET_URL}/storage/${agent.profile_photo}`}
                                                alt={agent.name}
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
                                    <h4 className="mb-1">{agent?.name}</h4>
                                    <p className="text-muted mb-3">{agent?.tag_line}</p>
                                    <div className="d-flex justify-content-center gap-2 mb-3">
                                        {agent?.google_profile && (
                                            <a href={agent.google_profile} target="_blank" className="btn btn-outline-primary btn-sm">
                                                <i className="fab fa-google me-1"></i> Google
                                            </a>
                                        )}
                                        {agent?.fb_profile && (
                                            <a href={agent.fb_profile} target="_blank" className="btn btn-outline-primary btn-sm">
                                                <i className="fab fa-facebook me-1"></i> Facebook
                                            </a>
                                        )}
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div className="col-md-8">
                            <div className="card">
                                <div className="card-header">
                                    <h5 className="card-title mb-0">Agent Information</h5>
                                </div>
                                <div className="card-body">
                                    <div className="row g-3">
                                        <div className="col-sm-6">
                                            <div className="border rounded p-3">
                                                <small className="text-muted d-block">Country Code</small>
                                                <div>{agent?.country_code || 'Not Available'}</div>
                                            </div>
                                        </div>
                                        <div className="col-sm-6">
                                            <div className="border rounded p-3">
                                                <small className="text-muted d-block">Mobile</small>
                                                <div>{agent?.mobile}</div>
                                            </div>
                                        </div>

                                        <div className="col-sm-6">
                                            <div className="border rounded p-3">
                                                <small className="text-muted d-block">Website</small>
                                                <div>{agent?.website_url || 'Not Available'}</div>
                                            </div>
                                        </div>

                                        <div className="col-sm-6">
                                            <div className="border rounded p-3">
                                                <small className="text-muted d-block">Country</small>
                                                <div>{agent?.country || 'Not Available'}</div>
                                            </div>
                                        </div>
                                        <div className="col-12">
                                            <div className="border rounded p-3">
                                                <small className="text-muted d-block">Tag Line</small>
                                                <div>{agent?.tag_line || 'Not Available'}</div>
                                            </div>
                                        </div>
                                        <div className="col-12">
                                            <div className="border rounded p-3">
                                                <small className="text-muted d-block">Address</small>
                                                <div>{agent?.address}</div>
                                            </div>
                                        </div>
                                        <div className="col-12">
                                            <div className="border rounded p-3">
                                                <small className="text-muted d-block">Location</small>
                                                <div>Lat: {agent?.lat}, Long: {agent?.long}</div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    {/* Sub Agents Section */}
                    <div className="row mt-4">
                        <div className="col-12">
                            <div className="card">
                                <div className="card-header d-flex justify-content-between align-items-center">
                                    <h5 className="card-title mb-0">Sub Agents</h5>
                                </div>
                                <div className="card-body">
                                    <div className="table-responsive">
                                        <table className="table table-hover">
                                            <thead>
                                                <tr>
                                                    <th style={{ width: '50px' }}>Photo</th>
                                                    <th>Name</th>
                                                    <th>Mobile</th>
                                                    <th>Tag Line</th>
                                                    <th>Address</th>
                                                    <th>User Type</th>
                                                    <th style={{ width: '100px' }}>Action</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                {agent?.children && agent.children.length > 0 ? (
                                                    agent.children.map((child) => (
                                                        <tr key={child.id}>
                                                            <td>
                                                                {child.profile_photo ? (
                                                                    <img
                                                                        src={`${import.meta.env.VITE_ASSET_URL}/storage/${child.profile_photo}`}
                                                                        alt={child.name}
                                                                        className="rounded-circle"
                                                                        style={{ width: '40px', height: '40px', objectFit: 'cover' }}
                                                                    />
                                                                ) : (
                                                                    <div className="bg-light rounded-circle d-flex align-items-center justify-content-center"
                                                                        style={{ width: '40px', height: '40px' }}>
                                                                        <i className="fas fa-user text-secondary"></i>
                                                                    </div>
                                                                )}
                                                            </td>
                                                            <td>{child.name}</td>
                                                            <td>{child.mobile}</td>
                                                            <td>{child.tag_line}</td>
                                                            <td>{child.address}</td>
                                                            <td>
                                                                <span className="badge bg-primary">
                                                                    {child.user_type?.user_type?.name || 'No Type'}
                                                                </span>
                                                            </td>
                                                            <td>
                                                                <Link
                                                                    href={route('agent.details', { id: child.id })}
                                                                    className="btn btn-sm btn-primary"
                                                                >
                                                                    <i className="fas fa-eye me-1"></i> View
                                                                </Link>
                                                            </td>
                                                        </tr>
                                                    ))
                                                ) : (
                                                    <tr>
                                                        <td colSpan={7} className="text-center py-4">
                                                            <div className="text-muted">
                                                                <i className="fas fa-users fa-2x mb-2"></i>
                                                                <p className="mb-0">No Sub Agents found</p>
                                                            </div>
                                                        </td>
                                                    </tr>
                                                )}
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    {/* Reviews Section */}
                    <div className="row mt-4">
                        <div className="col-12">
                            <div className="card">
                                <div className="card-header d-flex justify-content-between align-items-center">
                                    <h5 className="card-title mb-0">
                                        Agent Reviews
                                        {agent?.total_review && (
                                            <span className="text-muted fs-6 ms-2">({agent.total_review})</span>
                                        )}
                                    </h5>
                                </div>
                                <div className="card-body">
                                    {agent?.reviews && agent.reviews.length > 0 ? (
                                        <div className="row">
                                            {/* Rating Summary */}
                                            <div className="col-md-4 border-end">
                                                <div className="text-center mb-4">
                                                    <h1 className="display-4 mb-0">
                                                        {(agent.reviews.reduce((acc, review) => acc + Number(review.star), 0) / agent.reviews.length).toFixed(2)}
                                                    </h1>
                                                    <p className="text-muted">Average Rating</p>
                                                    <div className="d-flex justify-content-center">
                                                        {[1, 2, 3, 4, 5].map((star) => (
                                                            <i
                                                                key={star}
                                                                className={`fas fa-star ${star <= (agent.reviews.reduce((acc, review) => acc + Number(review.star), 0) / agent.reviews.length) ? 'text-warning' : 'text-muted'}`}
                                                            ></i>
                                                        ))}
                                                    </div>
                                                    <p className="mt-2 mb-0">Based on {agent.reviews.length} reviews</p>
                                                </div>

                                                {/* Rating Breakdown */}
                                                <div>
                                                    {[5, 4, 3, 2, 1].map((star) => {
                                                        const count = agent.reviews.filter(review => Number(review.star) === star).length;
                                                        const percentage = (count / agent.reviews.length) * 100;

                                                        return (
                                                            <div key={star} className="d-flex align-items-center mb-2">
                                                                <div className="text-muted me-2">{star} star</div>
                                                                <div className="progress flex-grow-1" style={{ height: '8px' }}>
                                                                    <div
                                                                        className="progress-bar bg-warning"
                                                                        style={{ width: `${percentage}%` }}
                                                                    ></div>
                                                                </div>
                                                                <div className="text-muted ms-2">{count}</div>
                                                            </div>
                                                        );
                                                    })}
                                                </div>
                                            </div>

                                            {/* Reviews List */}
                                            <div className="col-md-8">
                                                <div className="review-list">
                                                    {agent.reviews.map((review) => {
                                                        console.log('Review customer:', review.customer); // Add this line to debug
                                                        return (
                                                            <div key={review.id} className="border-bottom pb-3 mb-3">
                                                                <div className="d-flex align-items-center mb-3">
                                                                    <div className="me-3">
                                                                        {review.customer.profile_photo ? (
                                                                            <img
                                                                                src={`${import.meta.env.VITE_ASSET_URL}/storage/${review.customer.profile_photo}`}
                                                                                alt={review.customer.name}
                                                                                className="rounded-circle"
                                                                                style={{ width: '48px', height: '48px', objectFit: 'cover' }}
                                                                            />
                                                                        ) : (
                                                                            <div className="bg-light rounded-circle d-flex align-items-center justify-content-center"
                                                                                style={{ width: '48px', height: '48px' }}>
                                                                                <i className="fas fa-user text-secondary"></i>
                                                                            </div>
                                                                        )}
                                                                    </div>
                                                                    <div>
                                                                        <h6 className="mb-1">
                                                                            {review.customer.first_name && review.customer.last_name
                                                                                ? `${review.customer.first_name} ${review.customer.last_name}`
                                                                                : 'Anonymous Customer'}
                                                                        </h6>
                                                                        <div className="text-muted small">
                                                                            {review.customer.country_code} {review.customer.mobile}
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div className="d-flex align-items-center mb-2">
                                                                    <div className="me-2">
                                                                        {[1, 2, 3, 4, 5].map((star) => (
                                                                            <i
                                                                                key={star}
                                                                                className={`fas fa-star ${star <= Number(review.star) ? 'text-warning' : 'text-muted'}`}
                                                                            ></i>
                                                                        ))}
                                                                    </div>
                                                                    <div className="text-muted">
                                                                        {Number(review.star)}/5
                                                                    </div>
                                                                </div>
                                                                <div className="review-message">
                                                                    <p className="mb-0">{review.message}</p>
                                                                </div>
                                                            </div>
                                                        );  // Add semicolon here
                                                    })}
                                                </div>
                                            </div>
                                        </div>
                                    ) : (
                                        <div className="text-center py-5">
                                            <i className="fas fa-star-half-alt fa-3x text-muted mb-3"></i>
                                            <h5>No Reviews Yet</h5>
                                            <p className="text-muted mb-0">This agent hasn't received any reviews yet.</p>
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

export default AgentDetails;
