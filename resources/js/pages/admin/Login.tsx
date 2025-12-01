import { Head, useForm, usePage } from "@inertiajs/react";
import { useEffect } from "react";
import Swal from 'sweetalert2';

import '../../../css/assets/fonts/tabler-icons.min.css';
import '../../../css/assets/fonts/feather.css';
import '../../../css/assets/fonts/fontawesome.css';
import '../../../css/assets/fonts/material.css';
import '../../../css/assets/css/style.css';
import '../../../css/assets/css/style-preset.css';

const Login = () => {
    const { data, setData, post, processing, errors } = useForm({
        email: '',
        password: ''
    });

    // const { flash } = usePage().props;

    // const { props } = usePage<{ flash?: { success?: string; error?: string } }>();
    // const flash = props.flash || {}; // Prevents undefined errors
    // console.log("Flash messages:", props.flash);

    // Show alerts when flash messages change
    // useEffect(() => {
    //     if (flash.success) {
    //         Swal.fire({
    //             title: "Success!",
    //             text: flash.success,
    //             icon: "success",
    //             confirmButtonColor: "#4CAF50"
    //         });
    //     }

    //     if (flash.error) {
    //         Swal.fire({
    //             title: "Login Failed",
    //             text: flash.error,
    //             icon: "error",
    //             confirmButtonColor: "#d33"
    //         });
    //     }
    // }, [flash.success, flash.error]); // Re-run when flash messages change

    const handleSubmit = (e: React.FormEvent) => {
        e.preventDefault();
        post(route('login.submit'));
    };

    return (
        <>
            <Head title="Login | Group Tour" />
            <div className="auth-main">
                <div className="auth-wrapper v3">
                    <div className="auth-form">
                        <div className="auth-header">
                            <a href="#"><img src={`${import.meta.env.VITE_ASSET_URL}/images/group-logo.png`} alt="Group Tour Logo" /></a>
                        </div>
                        <div className="card my-5">
                            <div className="card-body">
                                <div className="d-flex justify-content-between align-items-end mb-4">
                                    <h3 className="mb-0"><b>Login</b></h3>
                                </div>
                                <form onSubmit={handleSubmit}>
                                    <div className="form-group mb-3">
                                        <label className="form-label">Email Address</label>
                                        <input
                                            type="email"
                                            className="form-control"
                                            placeholder="Email Address"
                                            value={data.email}
                                            onChange={(e) => setData("email", e.target.value)}
                                        />
                                        {errors.email && <span className="text-danger">{errors.email}</span>}
                                    </div>
                                    <div className="form-group mb-3">
                                        <label className="form-label">Password</label>
                                        <input
                                            type="password"
                                            className="form-control"
                                            placeholder="Password"
                                            value={data.password}
                                            onChange={(e) => setData("password", e.target.value)}
                                        />
                                        {errors.password && <span className="text-danger">{errors.password}</span>}
                                    </div>
                                    <div className="d-grid mt-4">
                                        <button type="submit" className="btn btn-primary" disabled={processing}>
                                            {processing ? "Logging in..." : "Login"}
                                        </button>
                                    </div>
                                </form>
                            </div>
                        </div>

                        <footer className="pc-footer">
                            <div className="footer-wrapper container-fluid">
                                <div className="row">
                                    <div className="col-sm my-1">
                                        <p className="m-0">Group Tour ♥ created by <a href="https://www.thecodersmind.com/" target="_blank">Coders Mind Pvt Ltd</a></p>
                                    </div>
                                </div>
                            </div>
                        </footer>

                    </div>
                </div>
            </div>
        </>
    );
};

export default Login;
