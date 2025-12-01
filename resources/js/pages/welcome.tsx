import { type SharedData } from '@/types';
import { Head, Link, usePage } from '@inertiajs/react';

export default function Welcome() {
    const { auth } = usePage<SharedData>().props;

    return (
        <>
            <Head title="Welcome" />
            <div style={{
                fontFamily: 'Segoe UI, Tahoma, Geneva, Verdana, sans-serif',
                background: '#f5f5f5',
                margin: 0,
                padding: 0,
                display: 'flex',
                justifyContent: 'center',
                alignItems: 'center',
                height: '100vh'
            }}>
                <div style={{
                    background: 'white',
                    padding: '40px',
                    borderRadius: '10px',
                    boxShadow: '0 10px 25px rgba(0, 0, 0, 0.1)',
                    textAlign: 'center'
                }}>
                    <h1 style={{ color: '#333', marginBottom: '10px' }}>Welcome to Our Site!</h1>
                    <p style={{ color: '#666' }}>We’re glad you’re here. Explore and enjoy your stay.</p>
                    <Link href={route('login')} className="button" style={{
                        display: 'inline-block',
                        marginTop: '20px',
                        backgroundColor: '#0d6efd',
                        color: 'white',
                        padding: '10px 20px',
                        borderRadius: '5px',
                        textDecoration: 'none',
                        fontWeight: 'bold'
                    }}>
                        Go to Admin
                    </Link>
                </div>
            </div>
        </>
    );
}
