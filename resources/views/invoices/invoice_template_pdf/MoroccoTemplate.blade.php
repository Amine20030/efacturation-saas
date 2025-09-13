<!doctype html>
<html lang="en">

<head>
    <meta http-equiv="Content-Type" content="text/html;charset=UTF-8">
    <link rel="icon" href="{{ asset('web/media/logos/favicon.ico') }}" type="image/png">
    <title>{{ __('messages.invoice.invoice_pdf') }}</title>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

    <!-- Bootstrap CSS v5.2.1 -->
    <style>
        @import url(https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap);
        @import url(https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;500;600;700&display=swap);
        .invoice-header{margin-bottom:2rem;margin-top:3rem;text-align:left}.border-top{border-top:1px solid #83b130!important}.border-bottom{border-bottom:1px solid #83b130!important}.border-bottom-gray{border-bottom:1px solid silver!important}.border-0{border:0 solid #fff!important}.product-table,.total-table{margin:0}.product-table tr td,.product-table tr th,.total-table tr td,.total-table tr th{border:0 solid #fff!important;padding:6px 0!important}.text-end{text-align:right!important}.companylogo{margin:0;padding:0;text-align:left}.invoice-header-inner{text-align:right}.invoice-header-inner h3{margin:0;padding:0}.details-section{margin-bottom:3rem}.invoice-header p{color:#555;font-size:16px;margin:5px 0}.text-color{color:#999}.invoice-date{padding:15px 0}.billedto,.invoice-date{border-bottom:1px solid silver;border-right:1px solid silver;border-top:1px solid silver}.billedto,.from{padding:15px 20px}.from{border-bottom:1px solid silver;border-left:1px solid silver;border-top:1px solid silver}.notes-terms,.regards{margin-top:2rem;padding:0 15px}*{margin:0;padding:0}body{font-family:Lato,DejaVu Sans,sans-serif;font-size:14px;padding:30px}.object-contain{-o-object-fit:contain;object-fit:contain}.font-color-gray{color:#7a7a7a}.main-heading{font-size:34px;font-weight:700;text-transform:uppercase}.header-right{text-align:right;vertical-align:top}.company-name,.logo{margin-bottom:8px;margin-left:18px}.font-weight-bold{font-weight:700}.address{margin-top:60px}.address tr:first-child td{padding-bottom:10px}.d-items-table{border:0;border-collapse:collapse;margin-top:40px;width:100%}.d-items-table thead{background:#2f353a;color:#fff}.d-items-table td,.d-items-table th{border-bottom:1px solid #ccc;font-size:14px;padding:8px;text-align:left;vertical-align:top}.d-invoice-footer{float:right;margin-top:15px;text-align:right;width:80%}.items-table{border-collapse:collapse;margin-top:40px;width:100%}.items-table td,.items-table th{font-size:14px;padding:8px;text-align:left;vertical-align:top}.invoice-footer{margin-top:15px;text-align:right;width:100%}.number-align{text-align:right!important}.invoice-currency-symbol{font-family:DejaVu Sans}.vertical-align-top{vertical-align:text-top}.tu{text-transform:uppercase}.l-col-66{width:100%}.thank{font-size:45px;font-style:italic;line-height:1.2em;padding-right:25px;text-align:center}.from-font-size,.to-font-size{font-size:15px}.table-striped tbody tr:nth-of-type(odd){background-color:unset!important}.right-align{text-align:right!important}.border-b{border-bottom:1px solid #000}.border-t{border-top:1px solid #000}.bg-black{background-color:#000}.bg-gray{background-color:#eaebec}.bg-gray-100{background-color:#f2f2f2}.bg-danger{background-color:#d71920}.bg-purple{background-color:#b57ebf}.text-purple{color:#b57ebf}.border-b-gray{border-bottom:1px solid #bbbdbf}.ps-5rem{padding-left:5rem}.header-section{overflow:hidden;position:relative}.header-section:after{background-color:#fff;content:"";height:100%;left:-53px;position:absolute;top:0;transform:skew(35deg);width:116%;z-index:0}.header-section table{position:relative;z-index:2}.header-section .invoice-text{position:relative}.header-section .invoice-text:after{background-color:#fff;content:"";height:100%;left:95%;position:absolute;top:0;transform:skew(36deg);width:29%}.bg-light,.table-striped tbody tr:nth-child(2n),.table-striped thead{background-color:#f8f9fa}.w-30{width:30%}.istanbul-template{font-family:Open Sans,sans-serif}.istanbul-template strong{font-weight:700}.istanbul-template .invoice-header .heading-text{position:relative;z-index:2}.istanbul-template .invoice-table{border-bottom:.5px solid #c6c6c6;font-family:Inter,sans-serif}.istanbul-template .invoice-table thead{background-color:#fb5c3a;color:#fff}.istanbul-template .bottom-line{background-color:#fb3f01;height:30px;overflow:hidden;position:relative;width:100%}.istanbul-template .bottom-line:after{background-color:#0e1c45;content:"";height:100%;left:-15px;position:absolute;top:0;transform:skew(35deg);width:62%;z-index:0}.font-gray-900{color:#1a1c21!important}.font-gray-600{color:#5e6470!important}.font-orange{color:#fb3f01}.border-top-gray{border-top:1px solid #c6c6c6}.z-10{z-index:10}.px-10{padding-left:40px;padding-right:40px}.h-25px{height:20px}.h-125px{height:100px}.mumbai-template{font-family:Open Sans,sans-serif}.mumbai-template .bottom-border,.mumbai-template .top-border{background-color:#3f478b;height:10px;width:100%}.mumbai-template .heading-text{background-color:#3f478b}.mumbai-template .invoice-table{border-bottom:.5px solid #c6c6c6;font-family:Inter,sans-serif}.mumbai-template .invoice-table thead{background-color:#3f478b;color:#fff}.mumbai-template .invoice-table thead th:first-child{border-bottom-left-radius:6px;border-top-left-radius:6px}.mumbai-template .invoice-table thead th:last-child{border-bottom-right-radius:6px;border-top-right-radius:6px}.mumbai-template .invoice-table tbody tr:nth-child(2n){background-color:#ededed}.mumbai-template .total-amount{background-color:#3f478b;border-radius:6px;color:#fff}.mumbai-template .total-amount td:first-child{border-bottom-left-radius:6px;border-top-left-radius:6px}.mumbai-template .total-amount td:last-child{border-bottom-right-radius:6px;border-top-right-radius:6px}.text-indigo{color:#3f478b}.hongkong-template{font-family:Open Sans,sans-serif;font-size:12px;font-weight:medium}.hongkong-template strong{font-weight:700}.hongkong-template .invoice-header .heading-text{position:relative}.hongkong-template .invoice-header .heading-text h1{color:#008fff;position:relative}.hongkong-template .invoice-table{border-bottom:.5px solid #c6c6c6;font-family:Inter,sans-serif}.hongkong-template .invoice-table thead{background-color:#008fff;border:1px solid transparent;color:#fff;overflow:hidden}.hongkong-template .invoice-table thead th:first-child{border-bottom-left-radius:6px;border-top-left-radius:6px}.hongkong-template .invoice-table thead th:last-child{border-bottom-right-radius:6px;border-top-right-radius:6px}.hongkong-template .invoice-table tbody tr:nth-child(2n){background-color:#ededed}.hongkong-template .total-amount{background-color:#008fff;border-radius:6px;color:#fff}.hongkong-template .total-amount td:first-child{border-bottom-left-radius:6px;border-top-left-radius:6px}.hongkong-template .total-amount td:last-child{border-bottom-right-radius:6px;border-top-right-radius:6px}.text-yellow{color:#f18a1b}.text-gray-600{color:#6d6e70}.tokyo-template{font-family:Open Sans,sans-serif}.tokyo-template strong{font-weight:700}.tokyo-template .heading-text h1{font-size:36px;font-weight:400;letter-spacing:4px}@media (max-width:424px){.tokyo-template .heading-text h1{font-size:24px}}.tokyo-template .invoice-table thead{background-color:#363b45;color:#fff;text-transform:uppercase}.tokyo-template .invoice-table thead tr th{padding:10px}.tokyo-template .invoice-table tbody tr td{border-bottom:.5px solid #bbbdbf;padding:10px}.tokyo-template .invoice-table tbody tr td:first-child{width:5%}.tokyo-template .invoice-table tbody tr td:nth-child(2){width:60%}.tokyo-template .invoice-table tbody tr td:first-child,.tokyo-template .invoice-table tbody tr td:nth-child(4),.tokyo-template .invoice-table tbody tr td:nth-child(6){background-color:#eaebec}.tokyo-template .total-amount{border-top:1px solid #363b45}.font-dark-gray{color:#363b45}.paris-template{font-family:Inter,sans-serif;font-size:12px}.paris-template .heading-text{padding:0}.paris-template .heading-text h1{display:inline-block;font-size:36px;font-weight:700;letter-spacing:4px}@media (max-width:496px){.paris-template .heading-text h1{font-size:24px}}@media (max-width:424px){.paris-template .heading-text h1{font-size:24px}}.paris-template .invoice-table{border-bottom:.5px solid #c6c6c6;font-family:Inter,sans-serif}.paris-template .invoice-table thead{background-color:#fab806;color:#fff}.paris-template .invoice-table tbody tr:nth-child(2n){background-color:#ededed}.p-10px{padding:10px}.text-green{color:#9dc23b}.fw-6{font-weight:600}.mb5{display:block;margin-bottom:5px}.img-logo{max-height:66px;max-width:100px}@media (max-width:424px){.img-logo{max-width:75px}}.fs-5{font-size:.938rem!important}.pe-10{padding-right:2.5rem!important}
        
        /* Bootstrap table styles */
        .table { width: 100%; margin-bottom: 1rem; color: #212529; border-collapse: collapse; }
        .table th, .table td { padding: 0.75rem; vertical-align: top; border-top: 1px solid #dee2e6; }
        .table thead th { vertical-align: bottom; border-bottom: 2px solid #dee2e6; }
        .table-bordered { border: 1px solid #dee2e6; }
        .table-bordered th, .table-bordered td { border: 1px solid #dee2e6; }
        .table-striped tbody tr:nth-of-type(odd) { background-color: rgba(0,0,0,.05); }
        .bg-light { background-color: #f8f9fa !important; }
        .text-uppercase { text-transform: uppercase !important; }
        .py-1 { padding-top: 0.25rem !important; padding-bottom: 0.25rem !important; }
        .text-break { word-wrap: break-word !important; word-break: break-word !important; }
        .text-nowrap { white-space: nowrap !important; }
        .number-align { text-align: right !important; }
        .font-size-15 { font-size: 15px !important; }
        .text-gray-700 { color: #374151 !important; }
        .fs-6 { font-size: 1rem !important; }
        .fw-bolder { font-weight: 700 !important; }
        .py-8 { padding-top: 2rem !important; padding-bottom: 2rem !important; }
        .px-0 { padding-left: 0 !important; padding-right: 0 !important; }
        .px-lg-10 { padding-left: 2.5rem !important; padding-right: 2.5rem !important; }
        .g-5 { gap: 1.25rem !important; }
        .g-xl-8 { gap: 2rem !important; }
        .row { display: flex; flex-wrap: wrap; margin-right: -0.75rem; margin-left: -0.75rem; }
        .col-xl-4 { flex: 0 0 33.333333%; max-width: 33.333333%; }
        .card { position: relative; display: flex; flex-direction: column; min-width: 0; word-wrap: break-word; background-color: #fff; background-clip: border-box; border: 1px solid rgba(0,0,0,.125); border-radius: 0.25rem; }
        .card-body { flex: 1 1 auto; padding: 1rem; }
        .card-xxl-stretch { flex: 1 0 auto; }
        .mb-xl-8 { margin-bottom: 2rem !important; }
        .d-flex { display: flex !important; }
        .flex-column { flex-direction: column !important; }
        .mt-5 { margin-top: 1.25rem !important; }
        .flex-stack { flex-direction: row !important; align-items: center !important; }
        .mb-5 { margin-bottom: 1.25rem !important; }
        .align-items-center { align-items: center !important; }
        .me-2 { margin-right: 0.5rem !important; }
        .form-label { margin-bottom: 0.5rem; font-weight: 500; line-height: 1.5; color: #374151; }
        .mb-3 { margin-bottom: 0.75rem !important; }
        .form-select { display: block; width: 100%; padding: 0.375rem 2.25rem 0.375rem 0.75rem; font-size: 1rem; font-weight: 400; line-height: 1.5; color: #212529; background-color: #fff; background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3e%3cpath fill='none' stroke='%23343a40' stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='m1 6 7 7 7-7'/%3e%3c/svg%3e"); background-repeat: no-repeat; background-position: right 0.75rem center; background-size: 16px 12px; border: 1px solid #ced4da; border-radius: 0.25rem; transition: border-color .15s ease-in-out,box-shadow .15s ease-in-out; }
        .form-select-solid { background-color: #f5f8fa; border-color: #f5f8fa; color: #5e6278; }
        .form-select-solid:focus { background-color: #f5f8fa; border-color: #009ef7; color: #5e6278; box-shadow: 0 0 0 0.25rem rgba(0,158,247,.25); }
    </style>


</head>

<body style="padding: 30px 15px !important;">
    @php $styleCss = 'style'; @endphp
    <div>
        <div class="">
            <div class="logo"><img width="100px" src="{{ getLogoUrl($invoice->tenant_id) }}" alt="no-image">
            </div>
        </div>

        <div class="card-body">
            <table class="table table-bordered w-100">
                <thead class="bg-light">
                    <tr>
                        <th class="py-1 text-uppercase" style="width:33.33% !important;">
                            {{ __('messages.common.from') }}</th>
                        <th class="py-1 text-uppercase" style="width:33.33% !important;">{{ __('messages.common.to') }}
                        </th>
                        <th class="py-1 text-uppercase" style="width:33.33% !important;">
                            {{ __('messages.common.invoice') }}</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td class="py-1 " style="">
                            <b>{{ __('messages.common.name') . ':' }}&nbsp;</b><span
                                class="text-break">{!! $setting['company_name'] !!}</span><br>
                                <b>{{ __('messages.common.address') . ':' }}&nbsp;</b><span
                                class="text-break">{!! $setting['company_address'] !!}</span><br>
                            @if (isset($setting['show_additional_address_in_invoice']) && $setting['show_additional_address_in_invoice'] == 1)
                                <div>
                                    {{ $setting['country'] . ', ' . $setting['state'] . ', ' . $setting['city'] . ', ' . $setting['zipcode'] . '.' }}
                                </div>
                            @endif
                            <b>{{ __('messages.user.phone') . ':' }}&nbsp;</b>{{ $setting['company_phone'] }}<br>
                            @if (isset($setting['show_additional_address_in_invoice']) && $setting['show_additional_address_in_invoice'] == 1)
                                <div><b>{{ __('messages.invoice.fax_no') . ':' }}&nbsp;</b>{{ $setting['fax_no'] }}
                                </div>
                            @endif
                            @if (!empty($setting['gst_no']))
                                <b>
                                    {{ getVatNoLabel() . ':' }}
                                </b>
                                    <span class="text-break">{{ $setting['gst_no'] }} </span>
                            @endif
                        </td>
                        <td class="py-1" style=" overflow:hidden; word-wrap: break-word; word-break: break-all;">
                            <b>{{ __('messages.common.name') . ':' }}&nbsp;</b>{{ $client->user->full_name }}<br>
                            <b>{{ __('messages.common.email') . ':' }}&nbsp;</b>
                            <div class="" style="width:200px; word-break: break-all!important; ">
                                {{ $client->user->email }}</div>

                            @if (!empty($client->address))
                                <b>{{ __('messages.common.address') . ':' }}&nbsp;</b>{{ $client->address }}
                            @endif
                            @if (!empty($client->vat_no))
                                <br><b>{{ getVatNoLabel() . ':' }}&nbsp;</b>{{ $client->vat_no }}
                            @endif
                        </td>
                        <td class="py-1" style="">
                            <div class="text-nowrap">
                                <b>{{ __('messages.invoice.invoice_id') . ':' }}</b>
                                &nbsp;#{{ $invoice->invoice_id }}
                            </div>
                            <div class="">
                                <strong class="font-size-15">{{ __('messages.invoice.invoice_date') . ':' }}</strong>
                                <p>{{ \Carbon\Carbon::parse($invoice->invoice_date)->translatedFormat(currentDateFormat()) }}
                                </p>
                            </div>
                            <div class="">
                                <strong class="font-size-15">{{ __('messages.invoice.due_date') . ':' }}</strong>
                                <p>{{ \Carbon\Carbon::parse($invoice->due_date)->translatedFormat(currentDateFormat()) }}
                                </p>
                            </div>
                        </td>
                    </tr>
                </tbody>
            </table>

            <div class="table-responsive-sm">
                <table class="table table-striped">
                    <thead>
                        <tr>
                            <th class="py-1" style="width:5%;">#</th>
                            <th class="py-1 text-uppercase">{{ __('messages.product.product') }}</th>
                            <th class="py-1 text-uppercase" style="width:9%;"> {{ __('messages.invoice.qty') }}</th>
                            <th class="py-1 text-uppercase text-nowrap" style="width:13%;">
                                {{ __('messages.product.unit_price') }}</th>
                            <th class="py-1 text-uppercase text-nowrap" style="width:12%;">
                                {{ __('messages.invoice.tax') . '(in %)' }}
                            </th>
                            <th class="py-1 text-uppercase number-align text-nowrap" style="width:14%;">
                                {{ __('messages.invoice.amount') }}</th>
                        </tr>
                    </thead>
                    <tbody>
                        @if (isset($invoice) && !empty($invoice))
                            @foreach ($invoice->invoiceItems as $key => $invoiceItems)
                                <tr class="">
                                    <td>{{ $key + 1 }}</td>
                                    @if (
                                        !empty($invoiceItems->product->description) &&
                                            (isset($setting['show_product_description']) && $setting['show_product_description'] == 1))
                                        <td style="width: 30%!important;" class="py-0">
                                        @else
                                        <td>
                                    @endif
                                    <p class="m-0"
                                        style="width:150px!important;word-wrap: break-word;
                                word-break: break-all;">
                                        {{ isset($invoiceItems->product->name) ? $invoiceItems->product->name : $invoiceItems->product_name ?? __('messages.common.n/a') }}
                                    </p>
                                    @if (
                                        !empty($invoiceItems->product->description) &&
                                            (isset($setting['show_product_description']) && $setting['show_product_description'] == 1))
                                        <span
                                            style="font-size: 12px; word-break: break-all">{{ $invoiceItems->product->description }}</span>
                                    @endif
                                    </td>
                                    <td class="text-start text-nowrap">{{ number_format($invoiceItems->quantity, 2) }}
                                    </td>
                                    <td class="text-start text-nowrap"><b
                                            class="euroCurrency">{{ isset($invoiceItems->price) ? getInvoiceCurrencyAmount($invoiceItems->price, $invoice->currency_id, true) : __('messages.common.n/a') }}</b>
                                    </td>
                                    <td class="text-center">
                                        @foreach ($invoiceItems->invoiceItemTax as $keys => $tax)
                                            {{ $tax->tax ?? __('messages.common.tax_n/a') }}
                                            @if (!$loop->last)
                                                ,
                                            @endif
                                        @endforeach
                                    </td>
                                    <td class="number-align text-nowrap"><b
                                            class="euroCurrency">{{ isset($invoiceItems->total) ? getInvoiceCurrencyAmount($invoiceItems->total, $invoice->currency_id, true) : __('messages.common.n/a') }}</b>
                                    </td>
                                </tr>
                            @endforeach
                        @endif
                    </tbody>
                </table>
            </div>
            {{-- <div class="row"> --}}
            <table class="mb-4  w-100">
                <tr>
                    <td class="w-75">
                        @if (!empty($invoice->paymentQrCode))
                            <div style="">
                                <strong
                                    style="font-size: ; margin-right: 142px"><b>{{ __('messages.payment_qr_codes.payment_qr_code') }}</b></strong><br>
                                <img class="mt-2 ml-3" src="{{ $invoice->paymentQrCode->qr_image }}" height="110"
                                    width="110">
                            </div>
                        @endif
                    </td>
                    <td class="w-25 text-end">
                        <table class="">
                            <tbody class="text-end">
                                <tr>
                                    <td class="left" style="padding-right: 30px">
                                        <strong>{{ __('messages.invoice.sub_total') . ':' }}</strong>
                                    </td>
                                    <td class="euroCurrency">
                                        {{ getInvoiceCurrencyAmount($invoice->amount, $invoice->currency_id, true) }}
                                    </td>
                                </tr>
                                <tr>
                                    <td class="left" style="padding-right: 30px">
                                        <strong>{{ __('messages.invoice.discount') . ':' }}</strong>
                                    </td>
                                    <td class="text-nowrap">
                                        @if ($invoice->discount == 0)
                                            <span>{{ __('messages.common.n/a') }}</span>
                                        @else
                                            @if (isset($invoice) && $invoice->discount_type == \App\Models\Invoice::FIXED)
                                                <b
                                                    class="euroCurrency">{{ isset($invoice->discount) ? getInvoiceCurrencyAmount($invoice->discount, $invoice->currency_id, true) : __('messages.common.n/a') }}</b>
                                            @else
                                                {{ $invoice->discount }}<span
                                                    {{ $styleCss }}="font-family: DejaVu Sans">&#37;</span>
                                            @endif
                                        @endif
                                    </td>
                                </tr>
                                <tr>
                                    @php
                                        $itemTaxesAmount = $invoice->amount + array_sum($totalTax);

                                        $invoiceTaxesAmount =
                                            ($itemTaxesAmount * $invoice->invoiceTaxes->sum('value')) / 100;
                                        $totalTaxes = array_sum($totalTax) + $invoiceTaxesAmount;
                                    @endphp
                                    <td class="left" style="padding-right: 30px">
                                        <strong>{{ __('messages.invoice.tax') . ':' }}</strong>
                                    </td>

                                    <td class="text-nowrap">
                                        {!! numberFormat($totalTaxes) != 0
                                            ? '<b class="euroCurrency">' . getInvoiceCurrencyAmount($totalTaxes, $invoice->currency_id, true) . '</b>'
                                            : __('messages.common.n/a') !!}
                                    </td>
                                </tr>

                                <tr>
                                    <td class="font-weight-bold" style="padding-right: 30px">
                                        {{ __('messages.invoice.total') . ': ' }}</td>
                                    <td class="text-nowrap">
                                        <b
                                            class="euroCurrency">{{ getInvoiceCurrencyAmount($invoice->final_amount, $invoice->currency_id, true) }}</b>
                                    </td>
                                </tr>

                                <tr>
                                    <td class="font-weight-bold text-nowrap" style="padding-right: 30px">
                                        {{ __('messages.admin_dashboard.total_due') . ': ' }}</td>
                                    <td class="text-nowrap" {{ $styleCss }}="color: red">
                                        <b
                                            class="euroCurrency">{{ getInvoiceCurrencyAmount(getInvoiceDueAmount($invoice->id), $invoice->currency_id, true) }}</b>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="font-weight-bold text-end text-nowrap" style="padding-right: 30px">
                                        {{ __('messages.admin_dashboard.total_paid') . ': ' }}
                                    </td>
                                    <td class="text-nowrap" {{ $styleCss }}="color: green">
                                        <b
                                            class="euroCurrency">{{ getInvoiceCurrencyAmount(getInvoicePaidAmount($invoice->id), $invoice->currency_id, true) }}</b>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </td>
                </tr>
            </table>
            {{-- </div> --}}
            @if (!empty($invoice->note))
            <div class="alert alert-primary text-muted" role="alert">
                <b class="text-dark">{{ __('messages.client.notes') . ':' }}</b> {!! nl2br($invoice->note ?? __('messages.common.not_available')) !!}
            </div>
            @endif
            @if (!empty($invoice->term))
            <div class="alert alert-light text-muted" role="alert">
                <b class="text-dark">{{ __('messages.invoice.terms') . ':' }}</b> {!! nl2br($invoice->term ?? __('messages.common.not_available')) !!}
            </div>
            @endif
            <div class="text-end w-25" style="position:relative; top:-50px; margin-left:auto;">
                <h6 class="text-indigo mt-5" {{ $styleCss }}="color:{{ $invoice_template_color }}">
                    <b>{{ __('messages.setting.regards') . ':' }}</b>
                </h6>
                <p class="fs-6 mb-0"><b>
                        {{ html_entity_decode(!empty($setting['app_name']) ? $setting['app_name'] : $userSetting['app_name']) }}</b></p>
            </div>
        </div>
    </div>

</body>

</html>
