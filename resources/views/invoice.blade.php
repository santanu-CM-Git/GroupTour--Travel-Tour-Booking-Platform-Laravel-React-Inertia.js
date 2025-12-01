<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Invoice #{{ $invoice_no }}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        @page {
            size: A4;
            margin: 20mm;
        }

        @media print {
            .no-print {
                display: none;
            }
        }

        body {
            font-family: Arial, sans-serif;
            font-size: 12px;
        }

        .invoice-header {
            padding: 10px 0;
            border-bottom: 1px solid #ddd;
        }

        .invoice-details {
            margin-bottom: 20px;
        }

        .invoice-container {
            width: 100%;
            max-width: 210mm;
            margin-left: auto;
            margin-right: 0;
        }

        table th, table td {
            font-size: 12px;
        }

        .card {
            box-shadow: none;
            border: 1px solid #ddd;
        }

        h1, h2, h4, h5 {
            margin-bottom: 10px;
        }

        .text-end p, .text-end h4, .text-end h5 {
            margin-bottom: 5px;
        }

        .mt-4 {
            margin-top: 1rem !important;
        }

        .mt-5 {
            margin-top: 2rem !important;
        }
    </style>
</head>
<body>
    <div class="invoice-container my-4">
        <!-- Print/Download Buttons (hidden in PDF/print) -->
        <div class="text-end mb-4 no-print">
            <button onclick="window.print()" class="btn btn-primary me-2">
                Print / Download Invoice
            </button>
            <!--<button onclick="downloadPDF()" class="btn btn-secondary">-->
            <!--    Download PDF-->
            <!--</button>-->
        </div>

        <!-- Invoice Content -->
        <div class="card">
            <div class="card-body">
                <div class="invoice-header row">
                    <div class="col-md-6">
                        <h2>{{ $company_details['name'] }}</h2>
                        <p>{{ $company_details['address'] }}</p>
                        <p>Phone: {{ $company_details['phone'] }}</p>
                        <p>Email: {{ $company_details['email'] }}</p>
                        @if(!empty($company_details['gst']))
                            <p>GSTIN: {{ $company_details['gst'] }}</p>
                        @endif
                    </div>
                    <div class="col-md-6 text-end">
                        <h1>INVOICE</h1>
                        <p>Invoice No: {{ $invoice_no }}</p>
                        <p>Date: {{ $invoice_date }}</p>
                    </div>
                </div>

                <div class="invoice-details">
                    <h4>Bill To:</h4>
                    <p>{{ $booking->customer->first_name }} {{ $booking->customer->last_name }}</p>
                    <p>Phone: {{ $booking->customer->country_code }} {{ $booking->customer->mobile }}</p>
                    <p>Address: {{ $booking->customer->address }}</p>
                </div>

                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th>Package Name</th>
                            <th>Travel Date</th>
                            <th>Adults</th>
                            <th>Children</th>
                            <th>Amount</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>{{ $booking->package->name }}</td>
                            <td>{{ $booking->start_date }} to {{ $booking->end_date }}</td>
                            <td>{{ $booking->adult }}</td>
                            <td>{{ $booking->children }}</td>
                            <td>₹{{ number_format($booking->amount, 2) }}</td>
                        </tr>
                    </tbody>
                </table>

                <div class="text-end">
                    <p>Sub Total: ₹{{ number_format($booking->amount, 2) }}</p>
                    <p>Coupon Discount: ₹{{ number_format($booking->coupon_discount, 2) }}</p>
                    <p>Tax: ₹{{ number_format($booking->tax, 2) }}</p>
                    <p><strong>Package Total: ₹{{ number_format($booking->amount - $booking->coupon_discount + $booking->tax, 2) }}</strong></p>
                </div>

                <!-- Platform Commission Section -->
                <div class="text-end mt-4">
                    <h5 class="mb-2">Platform Commission Breakdown:</h5>
                    <p>Platform Service Fee: ₹{{ number_format($booking->booking_fee, 2) }}</p>
                    <p>Platform GST ({{ $booking->platform_gst_percent ?? '18' }}%): ₹{{ number_format($booking->booking_tax, 2) }}</p>
                    <p><strong>Total Platform Charge: ₹{{ number_format($booking->booking_fee + $booking->booking_tax, 2) }}</strong></p>

                    @if(!empty($platform_details['gst']))
                        <p class="mt-2">Platform GSTIN: {{ $platform_details['gst'] }}</p>
                    @endif
                </div>

                <div class="text-end mt-4">
                    <h4>Paid Amount: ₹{{ number_format($booking->final_amount, 2) }}</h4>
                    @if($booking->refund_amount > 0)
                        <p>Refunded Amount: ₹{{ number_format($booking->refund_amount, 2) }}</p>
                    @endif
                </div>

                <div class="mt-5">
                    <p><small>This is a computer generated invoice and doesn't require a signature.</small></p>
                </div>
            </div>
        </div>
    </div>

    <script>
        function downloadPDF() {
            window.location.href = '{{ route("invoice.download", $booking->id) }}';
        }
    </script>
</body>
</html>
