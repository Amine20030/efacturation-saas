<?php

namespace App\Http\Controllers;

use App\Models\InvoiceSetting;
use App\Models\Setting;
use App\Repositories\SettingRepository;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Laracasts\Flash\Flash;

class InvoiceTemplateController extends AppBaseController
{
    protected $settingRepository;

    public function __construct(SettingRepository $settingRepo)
    {
        $this->settingRepository = $settingRepo;
    }

    public function invoiceTemplateView(): \Illuminate\View\View
    {
        $invoiceTemplate = InvoiceSetting::all()->toArray();
        $MoroccoTemplate = Setting::where('key', 'Morocco_invoice_template')->first();
        
        if (!$MoroccoTemplate) {
            $MoroccoTemplate = (object)['value' => 'MoroccoTemplate'];
        }

        return view('settings.setting-invoice', compact('invoiceTemplate', 'MoroccoTemplate'));
    }

    public function invoiceTemplateUpdate(Request $request): RedirectResponse
    {
        $this->settingRepository->updateInvoiceSetting($request->all());
        Flash::success(__('messages.flash.invoice_template_updated'));

        return redirect()->route('invoiceTemplate');
    }
}
