const Footer = () => {
    return (
        <footer className="pc-footer">
            <div className="footer-wrapper container-fluid">
                <div className="row">
                    <div className="col-sm my-1">
                        <p className="m-0">
                            Group Tour ♥ created by{' '}
                            <a href="https://www.thecodersmind.com/" target="_blank" rel="noopener noreferrer">
                                Coders Mind Pvt Ltd
                            </a>
                        </p>
                    </div>
                </div>
            </div>

            {/* Page Specific JS */}
            <script src="/assets/js/plugins/apexcharts.min.js"></script>
            <script src="/assets/js/pages/dashboard-default.js"></script>

            {/* Required JS */}
            <script src="../../css/assets/js/plugins/popper.min.js"></script>
            <script src="/assets/js/plugins/simplebar.min.js"></script>
            <script src="/assets/js/plugins/bootstrap.min.js"></script>
            <script src="/assets/js/fonts/custom-font.js"></script>
            <script src="/assets/js/pcoded.js"></script>
            <script src="/assets/js/plugins/feather.min.js"></script>

            {/* Layout & Style Settings */}
            <script>layout_change('light');</script>
            <script>change_box_container('false');</script>
            <script>layout_rtl_change('false');</script>
            <script>preset_change("preset-1");</script>
            <script>font_change("Public-Sans");</script>
        </footer>
    );
};

export default Footer;
