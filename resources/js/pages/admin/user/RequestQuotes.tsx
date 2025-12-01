import { useForm, usePage } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import React, { useEffect } from "react";
import { Link } from '@inertiajs/react';
import dayjs from 'dayjs';

interface Customer {
  id: number;
  first_name: string;
  last_name: string;
  country_code: string;
  mobile: string;
  email: string;
  address: string;
  country: string;
}

interface Quotes {
  id: number;
  customer_id: number;
  location: string;
  sdate: string;
  edate: string;
  edults: number;
  kids: number;
  created_at: string;
  customer: Customer;
}

const RequestQuotes = () => {
  const { data = [] } = usePage().props as {
    data?: Quotes[];
  };

  useEffect(() => {
    // Wait until DOM is fully loaded for jQuery
    const timer = setTimeout(() => {
      if (window.$ && $('#rq-table').length > 0) {
        $('#rq-table').DataTable({
          destroy: true,
          responsive: true,
          language: {
            emptyTable: `<div class="text-center py-4">
              <i class="fas fa-users fa-3x mb-3"></i>
              <h5>No Request Quote Found</h5>
              <p class="mb-0">Start by adding your first request</p>
            </div>`
          }
        });
      }
    }, 500);

    return () => {
      clearTimeout(timer);
      if (window.$ && $.fn.dataTable.isDataTable('#rq-table')) {
        $('#rq-table').DataTable().destroy();
      }
    };
  }, [data]);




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
                  <li className="breadcrumb-item active">Request Quotes</li>
                </ul>
              </div>
              <div className="col-md-12 d-flex justify-content-between align-items-center">
                <div className="page-header-title">
                  <h2 className="mb-0">Tour Quote Requests</h2>
                </div>
              </div>
            </div>
          </div>
        </div>

        {/* Quote Requests List */}
        <div className="row">
          <div className="col-sm-12">
            <div className="card">
              <div className="card-body">
                <div className="table-responsive">
                  <table id="rq-table" className="table table-hover">
                    <thead className="bg-light">
                      <tr>
                        <th>Request Info</th>
                        <th>Customer Details</th>
                        <th>Tour Requirements</th>
                        <th>Group Size</th>
                      </tr>
                    </thead>
                    <tbody>
                      {data.map((item) => (
                        <tr key={item.id}>
                          <td>
                            <div className="d-flex flex-column">
                              <span className="fw-medium">
                                <i className="fas fa-clock text-primary me-2"></i>
                                {dayjs(item.created_at).format('DD MMM YYYY')}
                              </span>
                              <small className="text-muted">
                                {dayjs(item.created_at).format('hh:mm A')}
                              </small>
                              <span className="badge bg-info mt-2">
                                <i className="fas fa-hashtag me-1"></i>
                                RQ-{item.id}
                              </span>
                            </div>
                          </td>
                          <td>
                            <div className="d-flex flex-column">
                              <span className="fw-medium">
                                <i className="fas fa-user text-primary me-2"></i>
                                {`${item.customer?.first_name} ${item.customer?.last_name}` ?? 'N/A'}
                              </span>
                              <small className="text-muted">
                                <i className="fas fa-phone-alt me-2"></i>
                                {item.customer.country_code} {item.customer.mobile}
                              </small>
                              <small className="text-muted">
                                <i className="fas fa-map-marker-alt me-2"></i>
                                {item.customer.country}
                              </small>
                            </div>
                          </td>
                          <td>
                            <div className="d-flex flex-column">
                              <div className="mb-2">
                                <i className="fas fa-map text-primary me-2"></i>
                                <span className="fw-medium">{item.location}</span>
                              </div>
                              <div className="d-flex align-items-center text-muted">
                                <div>
                                  <i className="fas fa-calendar-alt text-success me-2"></i>
                                  From: {dayjs(item.sdate).format('DD MMM YYYY')}
                                </div>
                                <div className="ms-3">
                                  <i className="fas fa-calendar-check text-danger me-2"></i>
                                  To: {dayjs(item.edate).format('DD MMM YYYY')}
                                </div>
                              </div>
                              <small className="text-muted mt-1">
                                <i className="fas fa-clock me-2"></i>
                                Duration: {dayjs(item.edate).diff(dayjs(item.sdate), 'days')} days
                              </small>
                            </div>
                          </td>
                          <td>
                            <div className="d-flex flex-column">
                              <div className="mb-2">
                                <i className="fas fa-user-friends text-primary me-2"></i>
                                <span className="fw-medium">{item.edults} Adults</span>
                              </div>
                              {item.kids > 0 && (
                                <div>
                                  <i className="fas fa-child text-warning me-2"></i>
                                  <span className="fw-medium">{item.kids} Children</span>
                                </div>
                              )}
                              <span className="badge bg-success mt-2">
                                <i className="fas fa-users me-1"></i>
                                Total: {item.edults + item.kids} Travelers
                              </span>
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

export default RequestQuotes;
