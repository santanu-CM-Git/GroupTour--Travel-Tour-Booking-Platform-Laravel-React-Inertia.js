import { Inertia } from '@inertiajs/inertia';
import { usePage } from '@inertiajs/react';
import { route } from 'ziggy-js';
import Layout from "@/components/admin/Layout";
import React, { useEffect } from "react";
import { Link } from '@inertiajs/react';


interface Coupon {
    id: number;
    coupon_code: string;
    coupon_type: string;
    discount_unit: number;
    user_type: string;
    sdate: string,
    edate: string,
    available_for: string,
    applied: number,
}

const CouponList = () => {
    const { coupons = [], flash } = usePage().props as {
        coupons?: Coupon[];
        flash?: { success?: string };
    };

    useEffect(() => {
        // Wait until DOM is fully loaded for jQuery
        const timer = setTimeout(() => {
          if (window.$ && $('#coupon-table').length > 0) {
            $('#coupon-table').DataTable({
              destroy: true,
              responsive: true,
            });
          }
        }, 500);

        return () => {
          clearTimeout(timer);
          if (window.$ && $.fn.dataTable.isDataTable('#coupon-table')) {
            $('#coupon-table').DataTable().destroy();
          }
        };
      }, [coupons]);



    return (
        <Layout>
            <section className="pc-container">
                <div className="pc-content">
                    {/* Breadcrumb and Header */}
                    <div className="page-header">
                        <div className="page-block">
                            <div className="row align-items-center">
                                <div className="col-md-12">
                                    <ul className="breadcrumb">
                                        <li className="breadcrumb-item"><Link href="/admin/dashboard">Home</Link></li>
                                        <li className="breadcrumb-item active">Coupon List</li>
                                    </ul>
                                </div>
                                <div className="col-md-12 d-flex justify-content-between align-items-center">
                                    <div className="page-header-title">
                                        <h2 className="mb-0">Coupon Management</h2>
                                    </div>
                                    <Link href={route('coupon.add')} className="btn btn-primary">
                                        <i className="fas fa-plus-circle me-2"></i>Create New Coupon
                                    </Link>
                                </div>
                            </div>
                        </div>
                    </div>

                    {flash?.success && (
                        <div className="alert alert-success alert-dismissible fade show" role="alert">
                            <i className="fas fa-check-circle me-2"></i>
                            {flash.success}
                            <button type="button" className="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    )}

                    {/* Coupon List */}
                    <div className="row">
                        <div className="col-sm-12">
                            <div className="card">
                                <div className="card-body">
                                    <div className="table-responsive">
                                        <table id="coupon-table" className="table table-hover">
                                            <thead className="bg-light">
                                                <tr>
                                                    <th>Coupon Details</th>
                                                    <th>Discount Info</th>
                                                    <th>Validity Period</th>
                                                    <th>Usage Stats</th>
                                                    <th className="text-center">Actions</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                {coupons.length > 0 ? coupons.map((item) => (
                                                    <tr key={item.id}>
                                                        <td>
                                                            <div className="d-flex flex-column">
                                                                <span className="fw-bold text-primary">
                                                                    <i className="fas fa-ticket-alt me-2"></i>
                                                                    {item.coupon_code}
                                                                </span>
                                                                <small className="text-muted">
                                                                    <i className="fas fa-users me-2"></i>
                                                                    {item.user_type}
                                                                </small>
                                                                <small className="text-muted">
                                                                    <i className="fas fa-tag me-2"></i>
                                                                    {item.available_for}
                                                                </small>
                                                            </div>
                                                        </td>
                                                        <td>
                                                            <div className="d-flex flex-column">
                                                                <span className="fw-medium">
                                                                    <i className="fas fa-percentage text-success me-2"></i>
                                                                    {item.discount_unit}
                                                                    {item.coupon_type === 'percentage' ? '%' : ' ₹'} Off
                                                                </span>
                                                                <small className="text-muted">
                                                                    Type: {item.coupon_type}
                                                                </small>
                                                            </div>
                                                        </td>
                                                        <td>
                                                            <div className="d-flex flex-column">
                                                                <div>
                                                                    <i className="fas fa-calendar-alt text-info me-2"></i>
                                                                    From: {new Date(item.sdate).toLocaleDateString()}
                                                                </div>
                                                                <div>
                                                                    <i className="fas fa-calendar-check text-danger me-2"></i>
                                                                    To: {new Date(item.edate).toLocaleDateString()}
                                                                </div>
                                                            </div>
                                                        </td>
                                                        <td>
                                                            <div className="d-flex align-items-center">
                                                                <i className="fas fa-chart-line text-primary me-2"></i>
                                                                <span className="badge bg-info">
                                                                    {item.applied} times used
                                                                </span>
                                                            </div>
                                                        </td>
                                                        <td className="text-center">
                                                            <Link
                                                                href={route('coupon.edit', item.id)}
                                                                className="btn btn-primary btn-sm"
                                                            >
                                                                <i className="fas fa-edit me-2"></i>
                                                                Edit
                                                            </Link>
                                                        </td>
                                                    </tr>
                                                )) : (
                                                    <tr>
                                                        <td colSpan={5} className="text-center py-5">
                                                            <div className="text-muted">
                                                                <i className="fas fa-ticket-alt fa-3x mb-3"></i>
                                                                <h5>No Coupons Found</h5>
                                                                <p className="mb-0">Start by creating your first coupon</p>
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
                </div>
            </section>
        </Layout>
    );
};

export default CouponList;
