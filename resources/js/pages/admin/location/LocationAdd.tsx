import { useForm ,usePage} from '@inertiajs/react';
import Layout from "@/components/admin/Layout";

const LocationAdd = () => {
    const {flash} = usePage().props as {
        flash?: {
            success?: string;
            error?: string;
            };
        }

    const { data, setData, post, processing, errors } = useForm({
        location_name: '',
        location_latitude: '',
        location_longitude: '',
        location_image: null,
        backgroud_image: null
    });

    const handleSubmit = (e) => {
        e.preventDefault();

        const formData = new FormData();
        formData.append('location_name', data.location_name);
        formData.append('location_latitude', data.location_latitude);
        formData.append('location_longitude', data.location_longitude);
        if (data.location_image) {
            formData.append('location_image', data.location_image);
        }
        if (data.backgroud_image) {
            formData.append('backgroud_image', data.backgroud_image);
        }

        post(route('location.submit'), {
            data: formData,
            headers: { 'Content-Type': 'multipart/form-data' }, // Optional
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
                                        <li className="breadcrumb-item" aria-current="page">Location Add</li>
                                    </ul>
                                </div>
                                <div className="col-md-12">
                                    <div className="page-header-title">
                                        <h2 className="mb-0">Location Add</h2>
                                    </div>
                                </div>
                                {flash?.success && (
                    <div className="alert alert-success">{flash.success}</div>
                    )}

                    {flash?.error && (
                    <div className="alert alert-danger">{flash.error}</div>
                    )}
                            </div>
                        </div>
                    </div>

                    <div className="row">
                        <div className="col-sm-12">
                            <div className="card">
                                <div className="card-header">
                                    <h3>Location</h3>
                                </div>
                                <div className="card-body">
                                    <form onSubmit={handleSubmit} encType="multipart/form-data">
                                        <div className="form-group">
                                            <label className="form-label">Location Name</label>
                                            <input className="form-control" type="text" name="location_name" id="location_name"
                                                   value={data.location_name}
                                                   onChange={(e) => setData("location_name", e.target.value)}/>
                                            {errors.location_name && <span className="text-danger">{errors.location_name}</span>}
                                        </div>

                                        <div className="form-group">
                                            <label className="form-label">Location Latitude</label>
                                            <input className="form-control" type="text" name="location_latitude" id="location_latitude"
                                                   value={data.location_latitude}
                                                   onChange={(e) => setData("location_latitude", e.target.value)}/>
                                            {errors.location_latitude && <span className="text-danger">{errors.location_latitude}</span>}
                                        </div>

                                        <div className="form-group">
                                            <label className="form-label">Location Longitude</label>
                                            <input className="form-control" type="text" name="location_longitude" id="location_longitude"
                                                   value={data.location_longitude}
                                                   onChange={(e) => setData("location_longitude", e.target.value)}/>
                                            {errors.location_longitude && <span className="text-danger">{errors.location_longitude}</span>}
                                        </div>

                                        <div className="form-group">
                                            <label className="form-label">Image of Location</label>
                                            <input className="form-control" type="file" name="location_image" id="location_image"
                                                   onChange={(e) => setData("location_image", e.target.files?.[0] || null)}/>
                                            {errors.location_image && <span className="text-danger">{errors.location_image}</span>}
                                        </div>

                                        <div className="form-group">
                                            <label className="form-label">Background Image</label>
                                            <input className="form-control" type="file" name="backgroud_image" id="backgroud_image"
                                                   onChange={(e) => setData("backgroud_image", e.target.files?.[0] || null)}/>
                                            {errors.backgroud_image && <span className="text-danger">{errors.backgroud_image}</span>}
                                        </div>

                                        <div className="card-footer">
                                            <button type="submit" className="btn btn-primary me-2" disabled={processing}>
                                                {processing ? "Submitting..." : "Submit"}
                                            </button>
                                            <button type="reset" className="btn btn-secondary" onClick={() => setData({
                                                location_name: '',
                                                location_latitude: '',
                                                location_longitude: '',
                                                location_image: null
                                            })}>Cancel</button>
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
}

export default LocationAdd;
