import { useForm } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import React, { useEffect } from "react";

const LocationEdit = ({ location }: any) => {
    useEffect(() => {
        if (!location) {
            console.error("Location data not found.");
        }
    }, [location]);

    if (!location) {
        return <div className="p-4 text-danger">Location data not found.</div>;
    }

    const { data, setData, post, processing, errors, reset } = useForm({
        id: location.id,
        location_name: location.name || '',
        location_latitude: location.latitude || '',
        location_longitude: location.longitude || '',
        location_image: null as File | null,
        background_image: null as File | null,
    });

    const handleSubmit = (e: React.FormEvent) => {
        e.preventDefault();

        const formData = new FormData();
        formData.append('id', data.id);
        formData.append('location_name', data.location_name);
        formData.append('location_latitude', data.location_latitude);
        formData.append('location_longitude', data.location_longitude);
        if (data.location_image) {
            formData.append('location_image', data.location_image);
        }
        if (data.background_image) {
            formData.append('background_image', data.background_image);
        }
        formData.append('_method', 'PUT');

        post(route('location.update', data.id), {
            data: formData,
            forceFormData: true,
        });
    };

    const handleCancel = () => {
        setData({
            id: location.id,
            location_name: location.name || '',
            location_latitude: location.latitude || '',
            location_longitude: location.longitude || '',
            location_image: null,
            background_image: null
        });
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
                                        <li className="breadcrumb-item"><a href="#">Location</a></li>
                                        <li className="breadcrumb-item active" aria-current="page">Location Edit</li>
                                    </ul>
                                </div>
                                <div className="col-md-12">
                                    <div className="page-header-title">
                                        <h2 className="mb-0">Location Edit</h2>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div className="row">
                        <div className="col-sm-12">
                            <div className="card">
                                <div className="card-header">
                                    <h3>Edit Location</h3>
                                </div>
                                <div className="card-body">
                                    <form onSubmit={handleSubmit} encType="multipart/form-data">
                                        <div className="form-group">
                                            <label className="form-label">Location Name</label>
                                            <input
                                                className="form-control"
                                                type="text"
                                                name="location_name"
                                                value={data.location_name}
                                                onChange={(e) => setData("location_name", e.target.value)}
                                            />
                                            {errors.location_name && <span className="text-danger">{errors.location_name}</span>}
                                        </div>

                                        <div className="form-group">
                                            <label className="form-label">Location Latitude</label>
                                            <input
                                                className="form-control"
                                                type="text"
                                                name="location_latitude"
                                                value={data.location_latitude}
                                                onChange={(e) => setData("location_latitude", e.target.value)}
                                            />
                                            {errors.location_latitude && <span className="text-danger">{errors.location_latitude}</span>}
                                        </div>

                                        <div className="form-group">
                                            <label className="form-label">Location Longitude</label>
                                            <input
                                                className="form-control"
                                                type="text"
                                                name="location_longitude"
                                                value={data.location_longitude}
                                                onChange={(e) => setData("location_longitude", e.target.value)}
                                            />
                                            {errors.location_longitude && <span className="text-danger">{errors.location_longitude}</span>}
                                        </div>

                                        <div className="form-group">
                                            <label className="form-label">Image of Location</label>
                                            <input
                                                className="form-control"
                                                type="file"
                                                name="location_image"
                                                onChange={(e) => setData("location_image", e.target.files?.[0] || null)}
                                            />
                                            {errors.location_image && <span className="text-danger">{errors.location_image}</span>}
                                        </div>

                                        <div className="form-group">
                                            <label className="form-label">Background Image</label>
                                            <input
                                                className="form-control"
                                                type="file"
                                                name="background_image"
                                                onChange={(e) => setData("background_image", e.target.files?.[0] || null)}
                                            />
                                            {errors.background_image && <span className="text-danger">{errors.background_image}</span>}
                                        </div>

                                        <div className="card-footer">
                                            <button type="submit" className="btn btn-primary me-2" disabled={processing}>
                                                {processing ? "Submitting..." : "Update"}
                                            </button>
                                            <button type="button" className="btn btn-secondary" onClick={handleCancel}>Reset</button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </Layout>
    );
};

export default LocationEdit;
