<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AdminController;
use App\Http\Controllers\TeacherController;
use App\Http\Controllers\StudentController;

Route::get('/', [AdminController::class, 'login'])->name('login');
Route::post('login', [AdminController::class, 'authenticate'])->name('authenticate');
Route::get('logout', [AdminController::class, 'logout'])->name('logout');

// Role-wise dashboards
Route::middleware(['auth'])->group(function () {
    Route::get('/admin/dashboard', [AdminController::class, 'adminDashboard'])->name('admin.dashboard');
        Route::get('/admin/UserManages', [AdminController::class, 'adminUserManages'])->name('admin.UserManages');


    Route::get('/teacher/dashboard', [TeacherController::class, 'teacherDashboard'])->name('teacher.dashboard');
    Route::get('/student/dashboard', [StudentController::class, 'studentDashboard'])->name('student.dashboard');
    Route::get('/parent/dashboard', [ParentController::class, 'parentDashboard'])->name('parent.dashboard');

    
});
Route::get('/admin/logout', [AdminController::class, 'logout'])->name('admin.logout');

        /* Menu Route */
        use App\Http\Controllers\MenuController;
        Route::get('/menu', [MenuController::class, 'index']);