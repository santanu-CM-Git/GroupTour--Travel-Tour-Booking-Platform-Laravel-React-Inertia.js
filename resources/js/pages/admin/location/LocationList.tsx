import { Inertia } from '@inertiajs/inertia';
import { usePage } from '@inertiajs/react';
import { route } from 'ziggy-js';
import Layout from "@/components/admin/Layout";
import { Link } from '@inertiajs/react';

interface Location {
    id: number;
    name: string;
    latitude: string;
    longitude: string;
    image: string;
}

const LocationList = () => {
    const { location, flash } = usePage().props as {
        location: Location[];
        flash?: { success?: string };
    };

    const handleDelete = (id: number) => {
        if (confirm('Are you sure you want to delete this location?')) {
            Inertia.delete(route('location.delete', id));
        }
    };

    return (
        <Layout>
            <section className="pc-container">
                <div className="pc-content">
                    {flash?.success && (
                        <div className="alert alert-success alert-dismissible fade show" role="alert">
                            {flash.success}
                            <button type="button" className="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    )}

                    {/* Breadcrumb and Header */}
                    <div className="page-header">
                        <div className="page-block">
                            <div className="row align-items-center">
                                <div className="col-md-12">
                                    <ul className="breadcrumb">
                                        <li className="breadcrumb-item"><Link href="#">Home</Link></li>
                                        <li className="breadcrumb-item active">Location List</li>
                                    </ul>
                                </div>
                                <div className="col-md-12 d-flex justify-content-between align-items-center">
                                    <div className="page-header-title">
                                        <h2 className="mb-0">Location List</h2>
                                    </div>
                                    <Link href={route('location.add')} className="btn btn-primary">
                                        <i className="fas fa-plus-circle me-2"></i>Add New Location
                                    </Link>
                                </div>
                            </div>
                        </div>
                    </div>

                    {/* Location Cards */}
                    <div className="row">
                        <div className="col-sm-12">
                            <div className="card">
                                <div className="card-body">
                                    <div className="table-responsive">
                                        <table className="table table-hover table-centered">
                                            <thead className="bg-light">
                                                <tr>
                                                    <th className="border-top-0">Location</th>
                                                    <th className="border-top-0">Coordinates</th>
                                                    <th className="border-top-0">Preview</th>
                                                    <th className="border-top-0 text-center">Actions</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                {location.length > 0 ? location.map((item) => (
                                                    <tr key={item.id}>
                                                        <td>
                                                            <h5 className="font-size-15 mb-0">{item.name}</h5>
                                                        </td>
                                                        <td>
                                                            <div className="text-muted">
                                                                <i className="fas fa-map-marker-alt text-primary me-2"></i>
                                                                {item.latitude}, {item.longitude}
                                                            </div>
                                                        </td>
                                                        <td>
                                                            {item.image ? (
                                                                <img
                                                                    src={`${import.meta.env.VITE_ASSET_URL}/storage/${item.image}`}
                                                                    alt={item.name}
                                                                    className="rounded"
                                                                    style={{
                                                                        width: '120px',
                                                                        height: '80px',
                                                                        objectFit: 'cover'
                                                                    }}
                                                                />
                                                            ) : (
                                                                <div className="bg-light rounded d-flex align-items-center justify-content-center"
                                                                     style={{ width: '120px', height: '80px' }}>
                                                                    <i className="fas fa-image fa-2x text-secondary"></i>
                                                                </div>
                                                            )}
                                                        </td>
                                                        <td className="text-center">
                                                            <div className="d-flex justify-content-center gap-2">
                                                                <Link
                                                                    href={route('location.edit', { id: item.id })}
                                                                    className="btn btn-soft-primary btn-sm"
                                                                    title="Edit"
                                                                >
                                                                    <i className="fas fa-edit"></i>
                                                                </Link>
                                                                {/* <button
                                                                    className="btn btn-soft-danger btn-sm"
                                                                    onClick={() => handleDelete(item.id)}
                                                                    title="Delete"
                                                                >
                                                                    <i className="fas fa-trash-alt"></i>
                                                                </button> */}
                                                            </div>
                                                        </td>
                                                    </tr>
                                                )) : (
                                                    <tr>
                                                        <td colSpan={4} className="text-center py-4">
                                                            <div className="text-muted">
                                                                <i className="fas fa-map-marked-alt fa-3x mb-3"></i>
                                                                <h5>No locations found</h5>
                                                                <p className="mb-0">Start by adding your first location</p>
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

export default LocationList;
