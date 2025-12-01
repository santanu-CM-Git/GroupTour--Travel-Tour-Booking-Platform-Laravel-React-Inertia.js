import { useForm, usePage } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import React, { useEffect } from "react";
import { Agent } from 'http';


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
        <div className="page-header">
          <div className="page-block">
            <div className="row align-items-center">
              <div className="col-md-12">
                <ul className="breadcrumb">
                  <li className="breadcrumb-item"><a href="#">Home</a></li>
                  <li className="breadcrumb-item"><a href="#">DataTable</a></li>
                  <li className="breadcrumb-item active">Active Packages List</li>
                </ul>
              </div>
              <div className="col-md-12">
                <div className="page-header-title">
                  <h2 className="mb-0">Active Packages List</h2>
                </div>
              </div>
            </div>
          </div>
        </div>

        <div className="row">
          <div className="col-sm-12">
            <div className="card">
              <div className="card-body">
                <div className="dt-responsive">
                  <table id="package-table" className="table table-striped table-bordered nowrap">
                    <thead>
                      <tr>
                        <th>Cover Photo</th>
                        <th>Agent Name</th>
                        <th>Name</th>
                        <th>Location</th>
                        <th>Trip Type</th>
                        <th>Trip date</th>
                        <th>Price</th>
                        <th>Available Slots</th>
                        <th>Status</th>
                        <th>Action</th>
                      </tr>
                    </thead>
                    <tbody>
                      {packages.length > 0 ? packages.map((item) => (
                        <tr key={item.id}>
                          <td>
                            {item.cover_photo ? (
                              <img
                                src={`${import.meta.env.VITE_ASSET_URL}/storage/${item.cover_photo}`}
                                alt={item.name}
                                width="120"
                                height="100"
                              />
                            ) : (
                              <span>No Image</span>
                            )}
                          </td>
                          <td>{item.agent?.name ?? 'N/A'}</td>
                          <td>{item.name}</td>
                          <td>{item.location}</td>
                          <td>{item.date_type === 0 ? 'Fixed Date Tour' : 'Custom Date Tour'}</td>
                          <td>{item.start_date}  -  {item.end_date}</td>
                          <td>{item.discounted_price}</td>
                          <td>{(item.seat_slots) - (item.booked_slots)}</td>
                          <td>{item.status}</td>
                          <td>
                            <a href={`/agent/deatils/${item.id}`} className="btn btn-success me-2">Details</a>
                          </td>
                        </tr>
                      )) : (
                        <tr>
                          <td colSpan={10} className="text-center">No packages found.</td>
                        </tr>
                      )}
                    </tbody>
                    <tfoot>
                      <tr>
                        <th colSpan={10} className="text-center">End of Packages List</th>
                      </tr>
                    </tfoot>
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
