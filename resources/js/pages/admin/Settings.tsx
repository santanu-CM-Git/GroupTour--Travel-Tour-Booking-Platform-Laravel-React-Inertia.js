import { useForm, router } from '@inertiajs/react';
import Layout from "@/components/admin/Layout";
import React, { useEffect } from "react";

const Settings = ({ setting }: any) => {
    useEffect(() => {
        if (!setting) {
            console.error("Setting data not found.");
        }
    }, [setting]);

    if (!setting) {
        return <div className="p-4 text-danger">Setting data not found.</div>;
    }

    const { data, setData, post, processing, errors } = useForm({
        id: setting.id,
        app_name: setting.app_name || '',
        app_logo: null,
        title: setting.title || '',
        sub_title: setting.sub_title || '',
        meta_title: setting.meta_title || '',
        meta_data: setting.meta_data || '',
        meta_keyword: setting.meta_keyword || '',
        tax: setting.tax || '',
        booking_fees: setting.booking_fees || ''
    });

    const handleSubmit = (e: React.FormEvent) => {
        e.preventDefault();

        const formData = new FormData();
        formData.append('id', data.id);
        formData.append('app_name', data.app_name);
        formData.append('title', data.title);
        formData.append('sub_title', data.sub_title);
        formData.append('meta_title', data.meta_title);
        formData.append('meta_data', data.meta_data);
        formData.append('meta_keyword', data.meta_keyword);
        formData.append('tax', data.tax);
        formData.append('booking_fees', data.booking_fees);
        if (data.app_logo) {
            formData.append('app_logo', data.app_logo);
        }
        formData.append('_method', 'PUT');

        router.post(route('setting.update', data.id), formData, {
            forceFormData: true,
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
                                        <li className="breadcrumb-item" aria-current="page">Setting</li>
                                    </ul>
                                </div>
                                <div className="col-md-12">
                                    <div className="page-header-title">
                                        <h2 className="mb-0">Edit Settings</h2>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div className="row">
                        <div className="col-sm-12">
                            <div className="card">
                                <div className="card-header"><h3>Settings</h3></div>
                                <div className="card-body">
                                    <form onSubmit={handleSubmit} encType="multipart/form-data">
                                        {/* <div className="form-group">
                                            <label className="form-label">App Name</label>
                                            <input className="form-control" type="text" name="app_name"
                                                   value={data.app_name}
                                                   onChange={(e) => setData("app_name", e.target.value)} />
                                            {errors.app_name && <span className="text-danger">{errors.app_name}</span>}
                                        </div>

                                        <div className="form-group">
                                            <label className="form-label">App Logo</label>
                                            <input className="form-control" type="file" name="app_logo"
                                                   onChange={(e) => setData("app_logo", e.target.files?.[0] || null)} />
                                            {errors.app_logo && <span className="text-danger">{errors.app_logo}</span>}
                                        </div>

                                        <div className="form-group">
                                            <label className="form-label">Title</label>
                                            <input className="form-control" type="text" name="title"
                                                   value={data.title}
                                                   onChange={(e) => setData("title", e.target.value)} />
                                            {errors.title && <span className="text-danger">{errors.title}</span>}
                                        </div>

                                        <div className="form-group">
                                            <label className="form-label">Sub Title</label>
                                            <input className="form-control" type="text" name="sub_title"
                                                   value={data.sub_title}
                                                   onChange={(e) => setData("sub_title", e.target.value)} />
                                            {errors.sub_title && <span className="text-danger">{errors.sub_title}</span>}
                                        </div>

                                        <div className="form-group">
                                            <label className="form-label">Meta Title</label>
                                            <input className="form-control" type="text" name="meta_title"
                                                   value={data.meta_title}
                                                   onChange={(e) => setData("meta_title", e.target.value)} />
                                            {errors.meta_title && <span className="text-danger">{errors.meta_title}</span>}
                                        </div>

                                        <div className="form-group">
                                            <label className="form-label">Meta Data</label>
                                            <input className="form-control" type="text" name="meta_data"
                                                   value={data.meta_data}
                                                   onChange={(e) => setData("meta_data", e.target.value)} />
                                            {errors.meta_data && <span className="text-danger">{errors.meta_data}</span>}
                                        </div>

                                        <div className="form-group">
                                            <label className="form-label">Meta Keyword</label>
                                            <input className="form-control" type="text" name="meta_keyword"
                                                   value={data.meta_keyword}
                                                   onChange={(e) => setData("meta_keyword", e.target.value)} />
                                            {errors.meta_keyword && <span className="text-danger">{errors.meta_keyword}</span>}
                                        </div> */}

                                        <div className="form-group">
                                            <label className="form-label">Tax</label>
                                            <input className="form-control" type="text" name="tax"
                                                   value={data.tax}
                                                   onChange={(e) => setData("tax", e.target.value)} />
                                            {errors.tax && <span className="text-danger">{errors.tax}</span>}
                                        </div>

                                        <div className="form-group">
                                            <label className="form-label">Booking Fees</label>
                                            <input className="form-control" type="text" name="booking_fees"
                                                   value={data.booking_fees}
                                                   onChange={(e) => setData("booking_fees", e.target.value)} />
                                            {errors.booking_fees && <span className="text-danger">{errors.booking_fees}</span>}
                                        </div>

                                        <button className="btn btn-primary mt-3" type="submit" disabled={processing}>
                                            {processing ? "Saving..." : "Save Settings"}
                                        </button>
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

export default Settings;
