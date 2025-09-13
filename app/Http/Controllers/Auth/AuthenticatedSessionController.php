<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use App\Http\Requests\Auth\LoginRequest;
use Illuminate\Contracts\Foundation\Application;
use Illuminate\Contracts\View\Factory;
use Illuminate\Contracts\View\View;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Validator;

class AuthenticatedSessionController extends Controller
{
    /**
     * Display the login view.
     *
     * @return Application|Factory|View|\Illuminate\View\View
     */
    public function create(): \Illuminate\View\View
    {
        return view('auth.login');
    }

    /**
     * Handle an incoming authentication request.
     */
    public function store(LoginRequest $request): RedirectResponse
    {
        try {
            if (getSuperAdminSettingKeyValue('enable_google_recaptcha')) {
                $validator = Validator::make($request->all(), [
                    'g-recaptcha-response' => ['required'],
                ], [
                    'g-recaptcha-response.required' => __('messages.setting.google_captcha_required'),
                    'g-recaptcha-response.recaptcha' => __('messages.setting.captcha_failed'),
                ]);

                if ($validator->fails()) {
                    return redirect()->back()
                        ->withErrors($validator)
                        ->withInput();
                }
            }
            $request->authenticate();

            $request->session()->regenerate();
            
            $user = $request->user();
            
            // Check roles with error handling
            if ($user->hasRole('super_admin')) {
                return redirect()->intended(getSuperAdminDashboardURL());
            } elseif ($user->hasRole('admin')) {
                return redirect()->intended(getAdminDashboardURL());
            } elseif ($user->hasRole('client')) {
                return redirect()->intended(getClientDashboardURL());
            }
            
            // If no role found, redirect to a default page
            return redirect()->intended('/');
            
        } catch (\Exception $e) {
            // Log the error for debugging
            \Log::error('Login error: ' . $e->getMessage());
            
            // Return to login with error message
            return redirect()->back()
                ->withErrors(['email' => 'An error occurred during login. Please try again.'])
                ->withInput();
        }
    }

    /**
     * Destroy an authenticated session.
     */
    public function destroy(Request $request): RedirectResponse
    {
        Auth::guard('web')->logout();

        $request->session()->invalidate();

        $request->session()->regenerateToken();

        return redirect('/login');
    }
}
