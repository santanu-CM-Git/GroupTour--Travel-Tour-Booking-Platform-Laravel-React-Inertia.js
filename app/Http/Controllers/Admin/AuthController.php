<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class AuthController extends Controller
{
    //
    public function login_submit(Request $request)
    {
        try {
            $request->validate([
                'email' => 'required|exists:admins,email',
                'password' => 'required'
            ]);

            if (Auth::guard('admin')->attempt($request->only('email', 'password'))) {
                return redirect()->route('dashboard')->with('success', 'Login successful!');
            }

            return back()->with('error', 'Invalid email or password. Please try again.');

        } catch (\Exception $e) {
            return back()->with('error', 'Something went wrong. Please try again.');
        }
    }

    public function logout (Request $request) {
        Auth::guard('admin')->logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();

        return redirect()->route('login'); // Redirect to login page after logout
    }

}
