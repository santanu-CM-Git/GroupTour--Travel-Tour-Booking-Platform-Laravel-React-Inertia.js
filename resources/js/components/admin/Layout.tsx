import { ReactNode, useEffect } from "react";
import Header from "./Header";
import Navbar from "./Navbar";
import Footer from "./Footer";

// Import styles (resource/css/assetes/...)
import '../../../css/assets/fonts/tabler-icons.min.css';
import '../../../css/assets/fonts/feather.css';
import '../../../css/assets/fonts/fontawesome.css';
import '../../../css/assets/fonts/material.css';
import '../../../css/assets/css/style.css';
import '../../../css/assets/css/style-preset.css';

interface LayoutProps {
  children: ReactNode;
}

// Access BASE_PATH from environment
const BASE_PATH = import.meta.env.VITE_BASE_PATH || '';

const Layout = ({ children }: LayoutProps) => {
  useEffect(() => {
    // Load JS files from the public directory (public/js..)
    const scripts = [
      `${BASE_PATH}/js/plugins/apexcharts.min.js`,
      `${BASE_PATH}/js/pages/dashboard-default.js`,
      `${BASE_PATH}/js/plugins/popper.min.js`,
      `${BASE_PATH}/js/plugins/simplebar.min.js`,
      `${BASE_PATH}/js/plugins/bootstrap.min.js`,
      `${BASE_PATH}/js/fonts/custom-font.js`,
      `${BASE_PATH}/js/pcoded.js`,
      `${BASE_PATH}/js/plugins/feather.min.js`
    ];

    scripts.forEach((src) => {
      const script = document.createElement("script");
      script.src = src;
      script.async = true;
      document.body.appendChild(script);
    });

    return () => {
      // Cleanup scripts on unmount
      scripts.forEach((src) => {
        const scriptTag = document.querySelector(`script[src="${src}"]`);
        if (scriptTag) scriptTag.remove();
      });
    };
  }, []);

  return (
    <div className="pc-layout">
      <div className="pc-wrapper">
        {/* Header */}
        <Header />

        <div className="pc-body d-flex">
          {/* Sidebar */}
          <Navbar />

          {/* Main Content Section */}
          <section className="pc-main-content flex-grow-1">{children}</section>
        </div>

        {/* Footer */}
        <Footer />
      </div>
    </div>
  );
};

export default Layout;
