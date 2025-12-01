import { Link , useForm, usePage } from '@inertiajs/react';

const Header = () => {
    const { auth } = usePage().props;
// console.log(auth);

    const { post } = useForm();

    const handleLogout = (e: React.MouseEvent) => {
        e.preventDefault(); // Prevent default link action
        post(route("logout")); // Calls Laravel logout route
    };

    return (
        <header className="pc-header">
            <div className="header-wrapper">
                <div className="ms-auto">
                    <ul className="list-unstyled">
                        <li className="dropdown pc-h-item header-user-profile">
                            <a
                                className="pc-head-link dropdown-toggle arrow-none me-0"
                                data-bs-toggle="dropdown"
                                role="button"
                                aria-haspopup="true"
                                aria-expanded="false"
                            >
                                <img src={`${import.meta.env.VITE_ASSET_URL}/images/user/avatar-2.jpg`} alt="user avatar" className="user-avtar" />
                                <span>{auth?.user?.name ?? 'Guest'}</span>
                            </a>
                            <div className="dropdown-menu dropdown-user-profile dropdown-menu-end pc-h-dropdown">
                                <div className="dropdown-header">
                                    <div className="d-flex mb-1">
                                        <div className="flex-shrink-0">
                                            <img src={`${import.meta.env.VITE_ASSET_URL}/images/user/avatar-2.jpg`} alt="user avatar" className="user-avtar wid-35" />
                                        </div>
                                        <div className="flex-grow-1 ms-3">
                                            <h6 className="mb-1">{auth?.user?.name ?? 'Guest'}</h6>
                                        </div>
                                        <button onClick={handleLogout} className="pc-head-link bg-transparent border-0">
                                            <i className="ti ti-power text-danger"></i>
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </li>
                    </ul>
                </div>
            </div>
        </header>
    );
};
export default Header;
