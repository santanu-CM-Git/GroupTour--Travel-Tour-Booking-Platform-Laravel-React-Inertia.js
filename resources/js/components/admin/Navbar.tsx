import { Link } from '@inertiajs/react';



const Navbar = () => {


    return (
        <nav className="pc-sidebar">
            <div className="navbar-wrapper">
                <div className="m-header">
                    <Link href={route('dashboard')} className="b-brand text-primary">
                        <img src={`${import.meta.env.VITE_ASSET_URL}/images/gt-logo-small.png`} alt="logo" />
                    </Link>
                </div>
                <div className="navbar-content">
                    <ul className="pc-navbar">
                        <li className={`pc-item ${route().current('dashboard') ? 'active' : ''}`}>
                            <Link href={route('dashboard')} className="pc-link">
                                <span className="pc-micon"><i className="ti ti-dashboard"></i></span>
                                <span className="pc-mtext">Dashboard</span>
                            </Link>
                        </li>
                        <li className={`pc-item ${route().current('location.add') ? 'active' : ''}`}>
                            <Link href={route('location.add')} className="pc-link">
                                <span className="pc-micon"><i className="ti ti-location"></i></span>
                                <span className="pc-mtext">Location Add</span>
                            </Link>
                        </li>
                        <li className={`pc-item ${route().current('location.list') ? 'active' : ''}`}>
                            <Link href={route('location.list')} className="pc-link">
                                <span className="pc-micon"><i className="ti ti-pin"></i></span>
                                <span className="pc-mtext">Location</span>
                            </Link>
                        </li>
                        {/* <li className="pc-item pc-hasmenu">
                            <a href="#" className="pc-link">
                                <span className="pc-micon"><i className="ti ti-menu"></i></span>
                                <span className="pc-mtext">Location</span>
                                <span className="pc-arrow"><i className="ti ti-chevron-right"></i></span>
                            </a>
                            <ul className="pc-submenu">
                                <li className="pc-item"><Link href="/location/add" className="pc-link">Location Add</Link></li>
                                <li className="pc-item"><Link href="/location/list" className="pc-link">Location List</Link></li>
                            </ul>
                        </li> */}
                        <li className={`pc-item ${route().current('agents') ? 'active' : ''}`}>
                            <Link href={route('agents')} className="pc-link">
                                <span className="pc-micon"><i className="ti ti-user"></i></span>
                                <span className="pc-mtext">Agents List</span>
                            </Link>
                        </li>

                        <li className={`pc-item ${route().current('users') ? 'active' : ''}`}>
                            <Link href={route('users')} className="pc-link">
                                <span className="pc-micon"><i className="ti ti-user-check"></i></span>
                                <span className="pc-mtext">Users List</span>
                            </Link>
                        </li>

                        <li className={`pc-item ${route().current('packages') ? 'active' : ''}`}>
                            <Link href={route('packages')} className="pc-link">
                                <span className="pc-micon"><i className="ti ti-box"></i></span>
                                <span className="pc-mtext">All Packages</span>
                            </Link>
                        </li>
                        <li className={`pc-item ${route().current('active.packages') ? 'active' : ''}`}>
                            <Link href={route('active.packages')} className="pc-link">
                                <span className="pc-micon"><i className="ti ti-shield-check"></i></span>
                                <span className="pc-mtext">Active Packages</span>
                            </Link>
                        </li>

                        <li className={`pc-item ${route().current('bookings') ? 'active' : ''}`}>
                            <Link href={route('bookings')} className="pc-link">
                                <span className="pc-micon"><i className="ti ti-bookmark"></i></span>
                                <span className="pc-mtext">Bookings</span>
                            </Link>
                        </li>

                        <li className={`pc-item ${route().current('transactions') ? 'active' : ''}`}>
                            <Link href={route('transactions')} className="pc-link">
                                <span className="pc-micon"><i className="ti ti-cash"></i></span>
                                <span className="pc-mtext">Transactions</span>
                            </Link>
                        </li>

                        <li className={`pc-item ${route().current('request.quotes') ? 'active' : ''}`}>
                            <Link href={route('request.quotes')} className="pc-link">
                                <span className="pc-micon"><i className="ti ti-zoom-question"></i></span>
                                <span className="pc-mtext">Request Quotes</span>
                            </Link>
                        </li>
                        <li className={`pc-item ${route().current('coupon.add') ? 'active' : ''}`}>
                            <Link href={route('coupon.add')} className="pc-link">
                                <span className="pc-micon"><i className="ti ti-ticket"></i></span>
                                <span className="pc-mtext">Coupon Add</span>
                            </Link>
                        </li>
                        <li className={`pc-item ${route().current('coupon.list') ? 'active' : ''}`}>
                            <Link href={route('coupon.list')} className="pc-link">
                                <span className="pc-micon"><i className="ti ti-bolt"></i></span>
                                <span className="pc-mtext">Coupon List</span>
                            </Link>
                        </li>

                        <li className={`pc-item ${route().current('setting') ? 'active' : ''}`}>
                            <Link href={route('setting')} className="pc-link">
                                <span className="pc-micon"><i className="ti ti-settings"></i></span>
                                <span className="pc-mtext">Settings</span>
                            </Link>
                        </li>

                        {/* Reports Section */}
                        <li className="pc-item pc-hasmenu">
                            <a href="#!" className="pc-link" onClick={(e) => {
                                e.preventDefault();
                                const element = e.currentTarget.parentElement;
                                element?.classList.toggle('pc-trigger');
                            }}>
                                <span className="pc-micon"><i className="ti ti-report"></i></span>
                                <span className="pc-mtext">Reports</span>
                                <span className="pc-arrow"><i className="ti ti-chevron-right"></i></span>
                            </a>
                            <ul className="pc-submenu">
                                <li className={`pc-item ${route().current('reports.agents') ? 'active' : ''}`}>
                                    <Link href={route('reports.agents')} className="pc-link">
                                        <i className="ti ti-search me-2"></i>
                                        Agent Reports
                                    </Link>
                                </li>
                                <li className={`pc-item ${route().current('reports.users') ? 'active' : ''}`}>
                                    <Link href={route('reports.users')} className="pc-link">
                                        <i className="ti ti-users me-2"></i>
                                        User Reports
                                    </Link>
                                </li>
                                <li className={`pc-item ${route().current('reports.packages') ? 'active' : ''}`}>
                                    <Link href={route('reports.packages')} className="pc-link">
                                        <i className="ti ti-package me-2"></i>
                                        Package Reports
                                    </Link>
                                </li>
                                <li className={`pc-item ${route().current('reports.bookings') ? 'active' : ''}`}>
                                    <Link href={route('reports.bookings')} className="pc-link">
                                        <i className="ti ti-book me-2"></i>
                                        Booking Reports
                                    </Link>
                                </li>
                                <li className={`pc-item ${route().current('reports.transactions') ? 'active' : ''}`}>
                                    <Link href={route('reports.transactions')} className="pc-link">
                                        <i className="ti ti-receipt me-2"></i>
                                        Transaction Reports
                                    </Link>
                                </li>
                            </ul>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>
    );
};

export default Navbar;
