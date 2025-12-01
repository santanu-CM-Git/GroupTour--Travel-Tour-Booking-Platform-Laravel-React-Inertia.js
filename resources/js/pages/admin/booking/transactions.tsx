import { useForm, usePage } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import React, { useEffect } from "react";
import { Link } from '@inertiajs/react';
import dayjs from 'dayjs';

interface Customer {
    id : number;
    first_name : string;
    last_name : string;
    country_code : string;
    mobile : string;
    country : string;
}

interface Package {
    id : number;
    name : string;
    location : string;
    cover_photo : string;
    price : number;
    discounted_price : number;
    children_price : string;
}

interface Booking {
  id: number;
  transaction_no : string;
}

interface Transaction {
    id : number;
    customer_id  : number;
    agent_id  : number;
    sub_agent_id : number;
    booking_id  : number;
    purpose : string;
    type : string;
    amount : number;
    created_at: string;
    updated_at: string;
    package?: Package; // query relation agent add here....
    customer?: Customer;
    booking?: Booking;
  }

  const TransactionList = () => {
    const { transactions = [] } = usePage().props as {
      transactions?: Transaction[];
    };
  console.log(transactions);


    useEffect(() => {
      // Wait until DOM is fully loaded for jQuery
      const timer = setTimeout(() => {
        if (window.$ && $('#transactions-table').length > 0) {
          $('#transactions-table').DataTable({
            destroy: true,
            responsive: true,
            language: {
                emptyTable: `<div class="text-center py-4">
                  <i class="fas fa-users fa-3x mb-3"></i>
                  <h5>No Transaction Found</h5>
                  <p class="mb-0">Start by adding your first transaction</p>
                </div>`
              }
          });
        }
      }, 500);

      return () => {
        clearTimeout(timer);
        if (window.$ && $.fn.dataTable.isDataTable('#transactions-table')) {
          $('#transactions-table').DataTable().destroy();
        }
      };
    }, [transactions]);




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
                    <li className="breadcrumb-item active">Transactions</li>
                  </ul>
                </div>
                <div className="col-md-12">
                  <div className="page-header-title">
                    <h2 className="mb-0">Transaction History</h2>
                  </div>
                </div>
              </div>
            </div>
          </div>

          {/* Transaction Summary Cards */}
          <div className="row mb-4">
            <div className="col-sm-6 col-lg-3">
              <div className="card bg-primary text-white">
                <div className="card-body">
                  <div className="d-flex align-items-center">
                    <i className="fas fa-money-bill-wave fa-3x me-3"></i>
                    <div>
                      <h6 className="mb-1">Total Transactions</h6>
                      <h3 className="mb-0">{transactions.length}</h3>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          {/* Transactions List */}
          <div className="row">
            <div className="col-sm-12">
              <div className="card">
                <div className="card-body">
                  <div className="table-responsive">
                    <table id="transactions-table" className="table table-hover">
                      <thead className="bg-light">
                        <tr>
                          <th>Transaction Details</th>
                          <th>Customer Information</th>
                          <th>Booking Details</th>
                          <th>Amount</th>
                        </tr>
                      </thead>
                      <tbody>
                        {transactions.map((item) => (
                          <tr key={item.id}>
                            <td>
                              <div className="d-flex flex-column">
                                <span className="fw-medium">
                                  <i className="fas fa-hashtag text-primary me-2"></i>
                                  {item.booking?.transaction_no || 'N/A'}
                                </span>
                                <small className="text-muted">
                                  <i className="far fa-clock me-2"></i>
                                  {dayjs(item.created_at).format('DD MMM YYYY, hh:mm A')}
                                </small>
                                <span className="badge bg-info mt-2">
                                  {item.purpose}
                                </span>
                              </div>
                            </td>
                            <td>
                              <div className="d-flex flex-column">
                                <span className="fw-medium">
                                  <i className="fas fa-user text-primary me-2"></i>
                                  {item.customer ? `${item.customer.first_name} ${item.customer.last_name}` : 'N/A'}
                                </span>
                                {item.customer && (
                                  <>
                                    <small className="text-muted">
                                      <i className="fas fa-phone-alt me-2"></i>
                                      {item.customer.country_code} {item.customer.mobile}
                                    </small>
                                    <small className="text-muted">
                                      <i className="fas fa-map-marker-alt me-2"></i>
                                      {item.customer.country}
                                    </small>
                                  </>
                                )}
                              </div>
                            </td>
                            <td>
                              {item.booking?.package && (
                                <div className="d-flex align-items-center gap-3">
                                  {item.booking.package.cover_photo ? (
                                    <img
                                      src={`${import.meta.env.VITE_ASSET_URL}/storage/${item.booking.package.cover_photo}`}
                                      alt={item.booking.package.name}
                                      className="rounded"
                                      style={{
                                        width: '80px',
                                        height: '60px',
                                        objectFit: 'cover'
                                      }}
                                    />
                                  ) : (
                                    <div className="rounded bg-light d-flex align-items-center justify-content-center"
                                         style={{ width: '80px', height: '60px' }}>
                                      <i className="fas fa-image fa-2x text-secondary"></i>
                                    </div>
                                  )}
                                  <div>
                                    <h6 className="mb-1">{item.booking.package.name}</h6>
                                    <small className="text-muted">
                                      <i className="fas fa-map-marker-alt me-2"></i>
                                      {item.booking.package.location}
                                    </small>
                                  </div>
                                </div>
                              )}
                            </td>
                            <td>
                              <div className="d-flex align-items-center">
                                <span className={`badge ${
                                  item.type === 'credit' ? 'bg-success' : 'bg-danger'
                                } me-2`}>
                                  {item.type === 'credit' ? '+' : '-'}
                                </span>
                                <span className="fw-medium">₹{item.amount}</span>
                              </div>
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

export default TransactionList;
