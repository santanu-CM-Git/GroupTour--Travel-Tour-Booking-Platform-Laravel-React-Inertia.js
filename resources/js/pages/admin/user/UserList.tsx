import { useForm, usePage } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import React, { useEffect } from "react";
import { Link } from '@inertiajs/react';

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

const UserList = () => {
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
          language: {
            emptyTable: `<div class="text-center py-4">
              <i class="fas fa-users fa-3x mb-3"></i>
              <h5>No User Found</h5>
              <p class="mb-0">Start by adding your first user</p>
            </div>`
          }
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
    <section className="pc-container">
      <div className="pc-content">
        {/* Breadcrumb and Header */}
        <div className="page-header">
          <div className="page-block">
            <div className="row align-items-center">
              <div className="col-md-12">
                <ul className="breadcrumb">
                  <li className="breadcrumb-item"><Link href="/admin/dashboard">Home</Link></li>
                  <li className="breadcrumb-item active">User List</li>
                </ul>
              </div>
              <div className="col-md-12 d-flex justify-content-between align-items-center">
                <div className="page-header-title">
                  <h2 className="mb-0">User List</h2>
                </div>
              </div>
            </div>
          </div>
        </div>

        {/* User List Table */}
        <div className="row">
          <div className="col-sm-12">
            <div className="card">
              <div className="card-body">
                <div className="table-responsive">
                  <table id="user-table" className="table table-hover">
                    <thead className="bg-light">
                      <tr>
                        <th style={{ width: '150px' }}>Profile</th>
                        <th>User Details</th>
                        <th>Contact Info</th>
                        <th>Location</th>
                        <th>Member Since</th>
                        <th className="text-center">Actions</th>
                      </tr>
                    </thead>
                    <tbody>
                      {users.map((item) => (
                        <tr key={item.id}>
                          <td>
                            <div className="d-flex align-items-center">
                              {item.profile_photo ? (
                                <img
                                  src={`${import.meta.env.VITE_ASSET_URL}/storage/${item.profile_photo}`}
                                  alt={`${item.first_name} ${item.last_name}`}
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
                            <h5 className="font-size-15 mb-1">{item.first_name} {item.last_name}</h5>
                            <p className="text-muted mb-0">User ID: {item.user_id}</p>
                          </td>
                          <td>
                            <div className="mb-1">
                              <i className="fas fa-phone-alt text-primary me-2"></i>
                              {item.country_code} {item.mobile}
                            </div>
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
                          <td className="text-center">
                            <Link
                              href={route('user.details', { id: item.id })}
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

export default UserList;
