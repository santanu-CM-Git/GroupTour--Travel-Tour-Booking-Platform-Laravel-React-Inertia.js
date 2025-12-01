import { useForm, usePage } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import React, { useEffect } from "react";
import { Link } from '@inertiajs/react';

interface Agent {
  id: number;
  name: string;
  country_code: string;
  mobile: number;
  tag_line: string;
  address: string;
  profile_photo: string;
  country: string;
  email: string;
  website_url: string;
  created_at: string;
  updated_at: string;
}

const AgentList = () => {
  const { agents = [] } = usePage().props as {
    agents?: Agent[];
  };



  useEffect(() => {
    // Wait until DOM is fully loaded for jQuery
    const timer = setTimeout(() => {
      if (window.$ && $('#agent-table').length > 0) {
        $('#agent-table').DataTable({
          destroy: true,
          responsive: true,
          language: {
            emptyTable: `<div class="text-center py-4">
              <i class="fas fa-users fa-3x mb-3"></i>
              <h5>No Agents Found</h5>
              <p class="mb-0">Start by adding your first agent</p>
            </div>`
          }
        });
      }
    }, 500);

    return () => {
      clearTimeout(timer);
      if (window.$ && $.fn.dataTable.isDataTable('#agent-table')) {
        $('#agent-table').DataTable().destroy();
      }
    };
  }, [agents]);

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
                  <li className="breadcrumb-item active">Agent List</li>
                </ul>
              </div>
              <div className="col-md-12 d-flex justify-content-between align-items-center">
                <div className="page-header-title">
                  <h2 className="mb-0">Agent List</h2>
                </div>

              </div>
            </div>
          </div>
        </div>

        {/* Agent Cards */}
        <div className="row">
          <div className="col-sm-12">
            <div className="card">
              <div className="card-body">
                <div className="table-responsive">
                  <table id="agent-table" className="table table-hover">
                    <thead className="bg-light">
                      <tr>
                        <th style={{ width: '150px' }}>Profile</th>
                        <th>Agent Details</th>
                        <th>Contact Info</th>
                        <th>Location</th>
                        <th>Member Since</th>
                        <th className="text-center">Actions</th>
                      </tr>
                    </thead>
                    <tbody>
                      {agents.map((item) => (
                        <tr key={item.id}>
                          <td>
                            <div className="d-flex align-items-center">
                              {item.profile_photo ? (
                                <img
                                  src={`${import.meta.env.VITE_ASSET_URL}/storage/${item.profile_photo}`}
                                  alt={item.name}
                                  className="rounded-circle"
                                  style={{
                                    width: '60px',
                                    height: '60px',
                                    objectFit: 'cover'
                                  }}
                                />
                              ) : (
                                <div
                                  className="rounded-circle bg-light d-flex align-items-center justify-content-center"
                                  style={{ width: '60px', height: '60px' }}
                                >
                                  <i className="fas fa-user fa-2x text-secondary"></i>
                                </div>
                              )}
                            </div>
                          </td>
                          <td>
                            <h5 className="font-size-15 mb-1">{item.name}</h5>
                            <p className="text-muted mb-0">{item.tag_line}</p>
                          </td>
                          <td>
                            <div className="mb-1">
                              <i className="fas fa-phone-alt text-primary me-2"></i>
                              {item.country_code} {item.mobile}
                            </div>
                            <div>
                              <i className="fas fa-envelope text-primary me-2"></i>
                              {item.email}
                            </div>
                            {item.website_url && item.website_url !== '#' && item.website_url !== '' && (
                              <div>
                                <i className="fas fa-globe text-primary me-2"></i>
                                <a
                                  href={item.website_url.startsWith('http') ? item.website_url : `https://${item.website_url}`}
                                  target="_blank"
                                  rel="noopener noreferrer"
                                  className="text-muted"
                                >
                                  {item.website_url}
                                </a>
                              </div>
                            )}
                          </td>
                          <td>
                            <div>
                              <i className="fas fa-map-marker-alt text-primary me-2"></i>
                              {item.address}
                            </div>
                            <div className="text-muted">
                              <i className="fas fa-flag text-primary me-2"></i>
                              {item.country}
                            </div>
                          </td>
                          <td>
                            <div>
                              <i className="fas fa-calendar text-primary me-2"></i>
                              {new Date(item.created_at).toLocaleDateString()}
                            </div>
                          </td>
                          <td>
                            <Link
                              href={route('agent.details', { id: item.id })}
                              className="btn btn-primary btn-sm"
                            >
                              <i className="fas fa-eye me-2"></i>
                              View
                            </Link>
                          </td>
                        </tr>
                      ))}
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

export default AgentList;
