import { useForm, usePage } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import React, { useEffect } from "react";
import { Link } from '@inertiajs/react';
import dayjs from 'dayjs';


interface Booking {
  id: number;
  customer_id  : number;
  agent_id  : number;
  sub_agent_id : number;
  booking_type : string;
  package_id : number;
  start_date : string;
  end_date : string;
  adult : number;
  children : number;
  amount : number;
  coupon_code  : string;
  coupon_discount : number;
  final_amount : number;
  transaction_no : string;
  payment_status : string;
  paid_amount : number;
  status : string
  refund_condition : string;
  refund_amount : number;
  created_at : string;

  package ?: package; // query relation agent add here....
  customer ?: customer;
  agent ?: agent;
}

const BookingList = () => {
  const { bookings = [] } = usePage().props as {
    bookings?: Booking[];
  };
// console.log(bookings[0]?.customer);


  useEffect(() => {
    // Wait until DOM is fully loaded for jQuery
    const timer = setTimeout(() => {
      if (window.$ && $('#booking-table').length > 0) {
        $('#booking-table').DataTable({
          destroy: true,
          responsive: true,
          language: {
            emptyTable: `<div class="text-center py-4">
              <i class="fas fa-users fa-3x mb-3"></i>
              <h5>No Booking Found</h5>
              <p class="mb-0">Start by adding your first booking</p>
            </div>`
          }
        });
      }
    }, 500);

    return () => {
      clearTimeout(timer);
      if (window.$ && $.fn.dataTable.isDataTable('#booking-table')) {
        $('#booking-table').DataTable().destroy();
      }
    };
  }, [bookings]);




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
                  <li className="breadcrumb-item active">Booking List</li>
                </ul>
              </div>
              <div className="col-md-12 d-flex justify-content-between align-items-center">
                <div className="page-header-title">
                  <h2 className="mb-0">Tour Bookings</h2>
                </div>
              </div>
            </div>
          </div>
        </div>

        {/* Booking List */}
        <div className="row">
          <div className="col-sm-12">
            <div className="card">
              <div className="card-body">
                <div className="table-responsive">
                  <table id="booking-table" className="table table-hover">
                    <thead className="bg-light">
                      <tr>
                        <th>Booking Details</th>
                        <th>Tour Package</th>
                        <th>Customer & Agent Info</th>
                        <th>Payment Details</th>
                        <th>Status</th>
                      </tr>
                    </thead>
                    <tbody>
                      {bookings.map((item) => (
                        <tr key={item.id}>
                          <td>
                            <div className="d-flex flex-column">
                              <span className="fw-medium">
                                <i className="fas fa-calendar-check text-primary me-2"></i>
                                {dayjs(item.created_at).format('DD MMM YYYY')}
                              </span>
                              <small className="text-muted">
                                {dayjs(item.created_at).format('hh:mm A')}
                              </small>
                              <div className="mt-2">
                                <span className="badge bg-info me-2">
                                  <i className="fas fa-users me-1"></i>
                                  {item.adult} Adults, {item.children} Children
                                </span>
                              </div>
                            </div>
                          </td>
                          <td>
                            <div className="d-flex align-items-center gap-3">
                              {item.package.cover_photo ? (
                                <img
                                  src={`${import.meta.env.VITE_ASSET_URL}/storage/${item.package.cover_photo}`}
                                  alt={item.package.name}
                                  className="rounded"
                                  style={{
                                    width: '100px',
                                    height: '70px',
                                    objectFit: 'cover'
                                  }}
                                />
                              ) : (
                                <div
                                  className="rounded bg-light d-flex align-items-center justify-content-center"
                                  style={{ width: '100px', height: '70px' }}
                                >
                                  <i className="fas fa-image fa-2x text-secondary"></i>
                                </div>
                              )}
                              <div>
                                <h6 className="mb-1">{item.package.name}</h6>
                                <small className="text-muted d-block">
                                  <i className="fas fa-calendar-alt me-1"></i>
                                  {item.start_date} - {item.end_date}
                                </small>
                              </div>
                            </div>
                          </td>
                          <td>
                            <div className="mb-3">
                              <span className="fw-medium">Customer</span>
                              <div className="text-muted small">
                                <i className="fas fa-user me-1"></i> {item.customer.first_name} {item.customer.last_name}
                                <br />
                                <i className="fas fa-phone-alt me-1"></i> {item.customer.country_code} {item.customer.mobile}
                                <br />
                                <i className="fas fa-map-marker-alt me-1"></i> {item.customer.country}
                              </div>
                            </div>
                            <div>
                              <span className="fw-medium">Agent</span>
                              <div className="text-muted small">
                                <i className="fas fa-user-tie me-1"></i> {item.agent?.name ?? 'N/A'}
                                <br />
                                <i className="fas fa-phone-alt me-1"></i> {item.agent?.country_code} {item.agent?.mobile}
                              </div>
                            </div>
                          </td>
                          <td>
                            <div className="d-flex flex-column">
                              <div className="mb-2">
                                <span className="fw-medium">₹{item.final_amount}</span>
                                {item.coupon_discount > 0 && (
                                  <small className="text-success ms-2">
                                    (₹ {item.coupon_discount} off)
                                  </small>
                                )}
                              </div>
                              <div className="mb-2">
                                <span className={`badge ${
                                  item.payment_status === 'full' ? 'bg-success' :
                                  item.payment_status === 'partial' ? 'bg-warning' :
                                  'bg-danger'
                                }`}>
                                  {item.payment_status}
                                </span>
                                {item.payment_status === 'partial' ? '<small className="ms-2">₹{item.paid_amount} paid</small>' : '' } 
                              </div>
                              {item.refund_amount > 0 && (
                                <small className="text-danger">
                                  <i className="fas fa-undo me-1"></i>
                                  Refund: ₹{item.refund_amount}
                                </small>
                              )}
                            </div>
                          </td>
                          <td>
                            <span className={`badge ${
                              item.status === 'confirmed' ? 'bg-success' :
                              item.status === 'pending' ? 'bg-warning' :
                              item.status === 'cancelled' ? 'bg-danger' :
                              'bg-secondary'
                            }`}>
                              {item.status}
                            </span>
                          </td>
                        </tr>
                      ))
                    }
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

export default BookingList;
