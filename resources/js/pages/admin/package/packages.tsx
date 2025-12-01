import { useForm, usePage } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import React, { useEffect } from "react";
import { Link } from '@inertiajs/react';


interface Package {
  id: number;
  agent_id : string;
  sub_agent_id : number;
  name: string;
  location : string;
  location_id: string;
  cover_photo : string;
  seat_slots : number;
  booked_slots : number;
  price : number;
  discounted_price : number;
  children_price : number;
  date_type : number;
  start_date : string;
  end_date : string;
  status : string;

  agent : Agent; // query relation agent add here....
}

const PackagesList = () => {
  const { packages = [] } = usePage().props as {
    packages?: Package[];
  };



  useEffect(() => {
    // Wait until DOM is fully loaded for jQuery
    const timer = setTimeout(() => {
      if (window.$ && $('#package-table').length > 0) {
        $('#package-table').DataTable({
          destroy: true,
          responsive: true,
          language: {
            emptyTable: `<div class="text-center py-4">
              <i class="fas fa-users fa-3x mb-3"></i>
              <h5>No Package Found</h5>
              <p class="mb-0">Start by adding your first package</p>
            </div>`
          }
        });
      }
    }, 500);

    return () => {
      clearTimeout(timer);
      if (window.$ && $.fn.dataTable.isDataTable('#package-table')) {
        $('#package-table').DataTable().destroy();
      }
    };
  }, [packages]);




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
                  <li className="breadcrumb-item active">Packages List</li>
                </ul>
              </div>
              <div className="col-md-12 d-flex justify-content-between align-items-center">
                <div className="page-header-title">
                  <h2 className="mb-0">Tour Packages</h2>
                </div>
              </div>
            </div>
          </div>
        </div>

        {/* Packages List */}
        <div className="row">
          <div className="col-sm-12">
            <div className="card">
              <div className="card-body">
                <div className="table-responsive">
                  <table id="package-table" className="table table-hover">
                    <thead className="bg-light">
                      <tr>
                        <th style={{ width: '180px' }}>Package Info</th>
                        <th>Agent Details</th>
                        <th>Location & Dates</th>
                        <th>Pricing & Availability</th>
                        <th>Status</th>
                        <th className="text-center">Actions</th>
                      </tr>
                    </thead>
                    <tbody>
                      {packages.map((item) => (
                        <tr key={item.id}>
                          <td>
                            <div className="d-flex align-items-center gap-3">
                              {item.cover_photo ? (
                                <img
                                  src={`${import.meta.env.VITE_ASSET_URL}/storage/${item.cover_photo}`}
                                  alt={item.name}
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
                                <h6 className="mb-1">{item.name}</h6>
                                <span className="badge bg-info">
                                  {item.date_type == 0 ? 'Fixed Date' : 'Custom Date'}
                                </span>
                              </div>
                            </div>
                          </td>
                          <td>
                            <div className="d-flex flex-column">
                              <span className="fw-medium">{item.agent?.name ?? 'N/A'}</span>
                              <small className="text-muted">
                                <i className="fas fa-phone-alt me-1"></i>
                                {item.agent?.county_code} {item.agent?.mobile}
                              </small>
                              <small className="text-muted">
                                <i className="fas fa-map-marker-alt me-1"></i>
                                {item.agent?.country}
                              </small>
                            </div>
                          </td>
                          <td>
                            <div className="d-flex flex-column">
                              <span className="fw-medium">
                                <i className="fas fa-map me-2 text-primary"></i>
                                {item.location}
                              </span>
                              <small className="text-muted mt-2">
                                <i className="fas fa-calendar me-2"></i>
                                {item.start_date} - {item.end_date}
                              </small>
                            </div>
                          </td>
                          <td>
                            <div className="d-flex flex-column">
                              <div className="mb-1">
                                <span className="fw-medium">₹{item.discounted_price}</span>
                                {item.discounted_price < item.price && (
                                  <small className="text-decoration-line-through text-muted ms-2">
                                    ₹{item.price}
                                  </small>
                                )}
                              </div>

                              {item.date_type == 0
                                ?
                              (<div className="d-flex align-items-center">
                                <div className="progress flex-grow-1" style={{ height: '6px' }}>
                                  <div
                                    className="progress-bar bg-success"
                                    style={{ width: `${((item.seat_slots - item.booked_slots) / item.seat_slots) * 100}%` }}
                                  ></div>
                                </div>
                                <span className="ms-2 text-muted small">
                                  {item.seat_slots - item.booked_slots} slots left
                                </span>
                              </div>)
                                : ''}

                            </div>
                          </td>
                          <td>
                            <span className={`badge ${
                              item.status === 'active' ? 'bg-success' :
                              item.status === 'pending' ? 'bg-warning' :
                              'bg-danger'
                            }`}>
                              {item.status}
                            </span>
                          </td>
                          <td className="text-center">
                            <Link
                              href={route('package.details', { id: item.id })}
                              className="btn btn-primary btn-sm"
                            >
                              <i className="fas fa-eye me-2"></i>
                              View Details
                            </Link>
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

export default PackagesList;
