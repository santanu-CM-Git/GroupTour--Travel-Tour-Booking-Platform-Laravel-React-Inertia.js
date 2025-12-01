import { useForm, usePage } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import React, { useEffect } from "react";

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
    status: string
}

const CouponEdit = () => {

    const { coupon } = usePage().props as {
            coupon?: Coupon; // ✅ Use the interface name 'Coupon'
        };

    useEffect(() => {
            if (!coupon) {
                console.error("Location data not found.");
            }
        }, [coupon]);

        if (!coupon) {
            return <div className="p-4 text-danger">Coupon data not found.</div>;
        }

  const { data, setData, put, processing, errors } = useForm({
    coupon_code: coupon.coupon_code,
    coupon_type: coupon.coupon_type,
    discount_unit: coupon.discount_unit,
    user_type: coupon.user_type,
    sdate: coupon.sdate,
    edate: coupon.edate,
    available_for: coupon.available_for,
    applied: coupon.applied,
    status: coupon.status,
  });

  const {flash} = usePage().props as {
    flash?: {
        success?: string;
        error?: string;
    };
  }

  const handleSubmit = (e) => {
    e.preventDefault();
    put(route('coupon.update',coupon.id));
  };

  return (
    <Layout>
      <section className="pc-container">
        <div className="pc-content">
          <div className="page-header">
            <div className="page-block">
              <div className="row align-items-center">
                <div className="col-md-12">
                  <ul className="breadcrumb">
                    <li className="breadcrumb-item"><a href="#">Home</a></li>
                    <li className="breadcrumb-item">Coupon</li>
                    <li className="breadcrumb-item active">Edit</li>
                  </ul>
                </div>
                <div className="col-md-12">
                  <h2 className="mb-0">Coupon Edit</h2>
                </div>
                {flash?.success && (
                    <div className="alert alert-success">{flash.success}</div>
                    )}

                    {flash?.error && (
                    <div className="alert alert-danger">{flash.error}</div>
                    )}
              </div>
            </div>
          </div>

          <div className="row">
            <div className="col-sm-12">
              <div className="card">
                <div className="card-header">
                  <h3>Add Coupon</h3>
                </div>
                <form onSubmit={handleSubmit}>
                  <div className="card-body">

                    <div className="form-group mb-3">
                      <label className="form-label">Coupon Code</label>
                      <input
                        type="text"
                        className="form-control"
                        value={data.coupon_code}
                        onChange={(e) => setData('coupon_code', e.target.value)}
                      />
                      {errors.coupon_code && <div className="text-danger">{errors.coupon_code}</div>}
                    </div>

                    <div className="form-group mb-3">
                      <label className="form-label">Coupon Type</label>
                      <select
                        className="form-control"
                        value={data.coupon_type}
                        onChange={(e) => setData('coupon_type', e.target.value)}
                      >
                        <option value="">Select</option>
                        {/* <option value="flat">Flat</option> */}
                        <option value="percentage">Percentage</option>
                      </select>
                      {errors.coupon_type && <div className="text-danger">{errors.coupon_type}</div>}
                    </div>

                    <div className="form-group mb-3">
                      <label className="form-label">Discount Percentage</label>
                      <input
                        type="number"
                        className="form-control"
                        value={data.discount_unit}
                        onChange={(e) => setData('discount_unit', e.target.value)}
                      />
                      {errors.discount_unit && <div className="text-danger">{errors.discount_unit}</div>}
                    </div>

                    <div className="form-group mb-3">
                      <label className="form-label">User Type</label>
                      <select
                        className="form-control"
                        value={data.user_type}
                        onChange={(e) => setData('user_type', e.target.value)}
                      >
                        <option value="">Select</option>
                        <option value="new_user">New User</option>
                        <option value="all_user">All User</option>
                      </select>
                      {errors.coupon_type && <div className="text-danger">{errors.user_type}</div>}
                    </div>


                    <div className="form-group mb-3">
                      <label className="form-label">Start Date</label>
                      <input
                        type="date"
                        className="form-control"
                        value={data.sdate}
                        onChange={(e) => setData('sdate', e.target.value)}
                      />
                      {errors.sdate && <div className="text-danger">{errors.sdate}</div>}
                    </div>

                    <div className="form-group mb-3">
                      <label className="form-label">End Date</label>
                      <input
                        type="date"
                        className="form-control"
                        value={data.edate}
                        onChange={(e) => setData('edate', e.target.value)}
                      />
                      {errors.edate && <div className="text-danger">{errors.edate}</div>}
                    </div>

                    <div className="form-group mb-3">
                      <label className="form-label">Available For</label>
                      <input
                        type="text"
                        className="form-control"
                        value={data.available_for}
                        onChange={(e) => setData('available_for', e.target.value)}
                      />
                      {errors.available_for && <div className="text-danger">{errors.available_for}</div>}
                    </div>

                    <div className="form-group mb-3">
                      <label className="form-label">Applied</label>
                      <input
                        type="text"
                        className="form-control"
                        value={data.applied}
                        onChange={(e) => setData('applied', e.target.value)}
                      />
                      {errors.applied && <div className="text-danger">{errors.applied}</div>}
                    </div>

                    <div className="form-group mb-3">
                      <label className="form-label">Status</label>
                      <select
                        className="form-control"
                        value={data.status}
                        onChange={(e) => setData('status', e.target.value)}
                      >
                        <option value="">Select</option>
                        <option value="Active">Active</option>
                        <option value="Inactive">Inactive</option>
                      </select>
                      {errors.status && <div className="text-danger">{errors.status}</div>}
                    </div>
                  </div>
                  <div className="card-footer">
                    <button type="submit" className="btn btn-primary me-2" disabled={processing}>
                      {processing ? 'Submitting...' : 'Submit'}
                    </button>
                    <button type="button" className="btn btn-secondary" onClick={() => window.history.back()}>
                      Cancel
                    </button>
                  </div>
                </form>
              </div>
            </div>
          </div>
        </div>
      </section>
    </Layout>
  );
};

export default CouponEdit;
