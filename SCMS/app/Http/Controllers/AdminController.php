<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\User;

class AdminController extends Controller
{   

    public function login()
    {
        return view('login');
    }

    public function authenticate(Request $request)
    {
        $request->validate([
            'email'    => 'required|email',
            'password' => 'required'
        ]);



        if (Auth::attempt($request->only('email', 'password'))) {
            $request->session()->regenerate();

            $role = Auth::user()->role;

            // ✅ Role wise redirect
            return match($role) {
                'admin'   => redirect()->route('admin.dashboard'),
                'teacher' => redirect()->route('teacher.dashboard'),
                'parent'  => redirect()->route('parent.dashboard'),
                default   => redirect()->route('student.dashboard'),
            };
        }

        return redirect()->route('login')->with('error', 'Login failed. Please check your credentials.');        
    }



    // Dashboards
         public function adminDashboard()   { return view('admin.main'); }
        
        // public function teacherDashboard() { return view('admin.dashboards.teacher'); }
        // public function studentDashboard() { return view('admin.dashboards.student'); }
         public function parentDashboard()  { return view('parent.main'); }


    // admin's page section
        public function adminUserManages() { return view('admin.user_manage'); }
        public function adminRolesPermit() { return view('admin.rolesPermit'); }
        public function adminSiteSetting() { return view('admin.siteSetting'); }
        public function adminReportAnalyti() { return view('admin.reportAnalyti'); }
        public function adminSecurity() { return view('admin.security'); }


    public function register()
    {
        // $user = new User();
        // $user->name = 'Admin';
        // $user->role = 'admin';
        // $user->email = 'admin@gmail.com';
        // $user->password = Hash::make('admin');
        // $user->save();

        $user = new User();
        $user->name  = 'Uma';
        $user->role = 'student';
        $user->email = 'uma@gmail.com';
        $user->password = Hash::make('umakayal'); // password hash
       
        $user->save();


        return redirect()->route('admin.login')->with('success', 'Your data has been saved successfully.');
    }


    public function logout()
    {
        Auth::guard('admin')->logout();
        return redirect()->route('login')->with('success', 'Logged Out Successful.');
    }
}

