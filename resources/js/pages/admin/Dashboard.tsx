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

interface User {
    id: number;
    user_id: number;
    country_code: string;
    mobile : number;
    first_name: string;
    last_name: string;
    address: string;
    country: string;
    profile_photo: string;
    created_at: string;

  }


const Dashboard = () => {

    const {
        agent_count = 0,
        user_count = 0,
        booking_count = 0,
        earnning_count = 0,
    } = usePage().props as {
        agent_count?: number;
        user_count?: number;
        booking_count?: number;
        earnning_count?: number;
      };

    const { bookings = [] } = usePage().props as {
        bookings?: Booking[];
      };
      useEffect(() => {
        // Wait until DOM is fully loaded for jQuery
        const timer = setTimeout(() => {
          if (window.$ && $('#booking-table').length > 0) {
            $('#booking-table').DataTable({
              destroy: true,
              responsive: true,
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


    //   Users Data fetch
      const { users = [] } = usePage().props as {
        users?: User[];
      };
      useEffect(() => {
        // Wait until DOM is fully loaded for jQuery
        const timer = setTimeout(() => {
          if (window.$ && $('#user-table').length > 0) {
            $('#user-table').DataTable({
              destroy: true,
              responsive: true,
            });
          }
        }, 500);

        return () => {
          clearTimeout(timer);
          if (window.$ && $.fn.dataTable.isDataTable('#user-table')) {
            $('#user-table').DataTable().destroy();
          }
        };
      }, [users]);


  return (
    <Layout>
      <div className="pc-container">
        <div className="pc-content">
          {/* Modern Header */}
          <div className="page-header bg-light rounded-3 shadow-sm p-4 mb-4">
            <div className="row align-items-center">
              <div className="col-12">
                <h3 className="mb-0">Dashboard Overview</h3>
              </div>
            </div>
          </div>

          {/* Attractive Stats Cards */}
          <div className="row g-4 mb-4">
            <div className="col-sm-6 col-xl-3">
              <div className="card border-0 shadow-sm h-100">
                <div className="card-body d-flex align-items-center">
                  <div className="rounded-circle bg-primary bg-opacity-10 p-3 me-3">
                    <i className="fas fa-users text-primary fa-2x"></i>
                  </div>
                  <div>
                    <h6 className="text-muted mb-1">Total Agents</h6>
                    <h3 className="mb-0">{agent_count}</h3>
                  </div>
                </div>
              </div>
            </div>
            <div className="col-sm-6 col-xl-3">
              <div className="card border-0 shadow-sm h-100">
                <div className="card-body d-flex align-items-center">
                  <div className="rounded-circle bg-success bg-opacity-10 p-3 me-3">
                    <i className="fas fa-user-friends text-success fa-2x"></i>
                  </div>
                  <div>
                    <h6 className="text-muted mb-1">Total Users</h6>
                    <h3 className="mb-0">{user_count}</h3>
                  </div>
                </div>
              </div>
            </div>
            <div className="col-sm-6 col-xl-3">
              <div className="card border-0 shadow-sm h-100">
                <div className="card-body d-flex align-items-center">
                  <div className="rounded-circle bg-warning bg-opacity-10 p-3 me-3">
                    <i className="fas fa-ticket-alt text-warning fa-2x"></i>
                  </div>
                  <div>
                    <h6 className="text-muted mb-1">Total Bookings</h6>
                    <h3 className="mb-0">{booking_count}</h3>
                  </div>
                </div>
              </div>
            </div>
            <div className="col-sm-6 col-xl-3">
              <div className="card border-0 shadow-sm h-100">
                <div className="card-body d-flex align-items-center">
                  <div className="rounded-circle bg-info bg-opacity-10 p-3 me-3">
                    <i className="fas fa-dollar-sign text-info fa-2x"></i>
                  </div>
                  <div>
                    <h6 className="text-muted mb-1">Total Earnings</h6>
                    <h3 className="mb-0">₹{earnning_count?.toLocaleString('en-IN', { minimumFractionDigits: 2, maximumFractionDigits: 2 }) || '0.00'}</h3>
                  </div>
                </div>
              </div>
            </div>
          </div>

          {/* Recent Bookings Table */}
          <div className="card border-0 shadow-sm mb-4">
            <div className="card-header bg-white py-3">
              <h5 className="mb-0">Recent Bookings</h5>
            </div>
            <div className="card-body">
              <div className="table-responsive">
                <table className="table table-hover">
                  <thead className="bg-light">
                    <tr>
                      <th>Date</th>
                      <th>Package</th>
                      <th>Agent</th>
                      <th>Customer</th>
                      <th>Amount</th>
                      <th>Status</th>
                    </tr>
                  </thead>
                  <tbody>
                    {bookings.length > 0 ? bookings.map((item) => (
                      <tr key={item.id}>
                        <td>{dayjs(item.created_at).format('DD MMM YYYY')}</td>
                        <td>
                          <div className="d-flex align-items-center">
                            {item.package.cover_photo && (
                              <img
                                src={`${import.meta.env.VITE_ASSET_URL}/storage/${item.package.cover_photo}`}
                                alt={item.package.name}
                                className="rounded me-2"
                                width="60"
                                height="40"
                                style={{ objectFit: 'cover' }}
                              />
                            )}
                            <div>{item.package.name}</div>
                          </div>
                        </td>
                        <td>
                          <div>{item.agent?.name || 'N/A'}</div>
                          <small className="text-muted">{item.agent?.mobile}</small>
                        </td>
                        <td>
                          <div>{item.customer.name || 'N/A'}</div>
                          <small className="text-muted">{item.customer.mobile}</small>
                        </td>
                        <td>
                          <div>₹{item.final_amount}</div>
                          {/* <small className="text-success">Paid: ₹{item.paid_amount}</small> */}
                        </td>
                        <td>
                          <span className={`badge bg-${item.status === 'completed' ? 'success' :
                            item.status === 'pending' ? 'warning' : 'danger'}`}>
                            {item.status}
                          </span>
                        </td>
                      </tr>
                    )) : (
                      <tr>
                        <td colSpan={6} className="text-center py-4">No bookings found</td>
                      </tr>
                    )}
                  </tbody>
                </table>
              </div>
            </div>
          </div>

          {/* Recent Users Table */}
          <div className="card border-0 shadow-sm">
            <div className="card-header bg-white py-3">
              <h5 className="mb-0">Recent Users</h5>
            </div>
            <div className="card-body">
              <div className="table-responsive">
                <table className="table table-hover">
                  <thead className="bg-light">
                    <tr>
                      <th>User</th>
                      <th>Contact</th>
                      <th>Location</th>
                      <th>Join Date</th>
                    </tr>
                  </thead>
                  <tbody>
                    {users.length > 0 ? users.map((item) => (
                      <tr key={item.id}>
                        <td>
                          <div className="d-flex align-items-center">
                            {item.profile_photo ? (
                              <img
                                src={`${import.meta.env.VITE_ASSET_URL}/storage/${item.profile_photo}`}
                                alt={item.first_name}
                                className="rounded-circle me-2"
                                width="40"
                                height="40"
                                style={{ objectFit: 'cover' }}
                              />
                            ) : (
                              <div className="rounded-circle bg-secondary bg-opacity-10 me-2 d-flex align-items-center justify-content-center"
                                style={{ width: 40, height: 40 }}>
                                <i className="fas fa-user text-secondary"></i>
                              </div>
                            )}
                            <div>
                              <div>{item.first_name} {item.last_name}</div>
                              <small className="text-muted">{item.country_code} {item.mobile}</small>
                            </div>
                          </div>
                        </td>
                        <td>{item.country_code} {item.mobile}</td>
                        <td>
                          <div>{item.address}</div>
                          <small className="text-muted">{item.country}</small>
                        </td>
                        <td>{dayjs(item.created_at).format('DD MMM YYYY')}</td>
                      </tr>
                    )) : (
                      <tr>
                        <td colSpan={4} className="text-center py-4">No users found</td>
                      </tr>
                    )}
                  </tbody>
                </table>
              </div>
            </div>
          </div>
        </div>
      </div>
    </Layout>
  );
};



export default Dashboard;
