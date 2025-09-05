<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class MenuSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        DB::table('menus')->truncate();

        DB::table('menus')->insert([
            // ================= Admin Dashboard =================
            ['id'=>1, 'title'=>'Admin Dashboard', 'url'=>'/admin/dashboard', 'parent_id'=>null, 'roles'=>'admin'],

            // Admin Sidebar
            ['id'=>2, 'title'=>'User Management', 'url'=>'/admin/users', 'parent_id'=>1, 'roles'=>'admin'],
            ['id'=>3, 'title'=>'Roles & Permissions', 'url'=>'/admin/roles', 'parent_id'=>1, 'roles'=>'admin'],
            ['id'=>4, 'title'=>'Site Settings', 'url'=>'/admin/settings', 'parent_id'=>1, 'roles'=>'admin'],
            ['id'=>5, 'title'=>'Reports & Analytics', 'url'=>'/admin/reports', 'parent_id'=>1, 'roles'=>'admin'],
            ['id'=>6, 'title'=>'Security Settings', 'url'=>'/admin/security', 'parent_id'=>1, 'roles'=>'admin'],
            ['id'=>7, 'title'=>'Notifications & Logs', 'url'=>'/admin/logs', 'parent_id'=>1, 'roles'=>'admin'],

            // Admin Main Content (Submenus)
            ['id'=>8,  'title'=>'Statistics Cards', 'url'=>null, 'parent_id'=>1, 'roles'=>'admin'],
            ['id'=>9,  'title'=>'Total Users', 'url'=>'/admin/statistics/users', 'parent_id'=>8, 'roles'=>'admin'],
            ['id'=>10, 'title'=>'Active Teachers', 'url'=>'/admin/statistics/teachers', 'parent_id'=>8, 'roles'=>'admin'],
            ['id'=>11, 'title'=>'Active Students', 'url'=>'/admin/statistics/students', 'parent_id'=>8, 'roles'=>'admin'],
            ['id'=>12, 'title'=>'Parents Registered', 'url'=>'/admin/statistics/parents', 'parent_id'=>8, 'roles'=>'admin'],

            ['id'=>13, 'title'=>'Graphs & Charts', 'url'=>null, 'parent_id'=>1, 'role'=>'admin'],
            ['id'=>14, 'title'=>'System Usage Analytics', 'url'=>'/admin/charts/usage', 'parent_id'=>13, 'roles'=>'admin'],
            ['id'=>15, 'title'=>'User Growth Graph', 'url'=>'/admin/charts/growth', 'parent_id'=>13, 'roles'=>'admin'],

            ['id'=>16, 'title'=>'Recent Activities', 'url'=>'/admin/activities', 'parent_id'=>1, 'roles'=>'admin'],

            // ================= Teacher Dashboard =================
            ['id'=>17, 'title'=>'Teacher Dashboard', 'url'=>'/teacher/dashboard', 'parent_id'=>null, 'roles'=>'teacher'],

            ['id'=>18, 'title'=>'Manage Students', 'url'=>'/teacher/students', 'parent_id'=>17, 'roles'=>'teacher'],
            ['id'=>19, 'title'=>'Upload Materials', 'url'=>'/teacher/materials', 'parent_id'=>17, 'roles'=>'teacher'],
            ['id'=>20, 'title'=>'Assignments & Submissions', 'url'=>'/teacher/assignments', 'parent_id'=>17, 'roles'=>'teacher'],
            ['id'=>21, 'title'=>'Class Schedule', 'url'=>'/teacher/schedule', 'parent_id'=>17, 'roles'=>'teacher'],
            ['id'=>22, 'title'=>'Settings', 'url'=>'/teacher/settings', 'parent_id'=>17, 'roles'=>'teacher'],

            // Teacher Main Content
            ['id'=>23, 'title'=>'Statistics Cards', 'url'=>null, 'parent_id'=>17, 'roles'=>'teacher'],
            ['id'=>24, 'title'=>'Total Students', 'url'=>'/teacher/statistics/students', 'parent_id'=>23, 'roles'=>'teacher'],
            ['id'=>25, 'title'=>'Active Classes', 'url'=>'/teacher/statistics/classes', 'parent_id'=>23, 'roles'=>'teacher'],
            ['id'=>26, 'title'=>'Pending Assignments', 'url'=>'/teacher/statistics/pending', 'parent_id'=>23, 'roles'=>'teacher'],

            ['id'=>27, 'title'=>'Charts', 'url'=>null, 'parent_id'=>17, 'role'=>'teacher'],
            ['id'=>28, 'title'=>'Student Performance Graph', 'url'=>'/teacher/charts/performance', 'parent_id'=>27, 'roles'=>'teacher'],
            ['id'=>29, 'title'=>'Attendance Pie Chart', 'url'=>'/teacher/charts/attendance', 'parent_id'=>27, 'roles'=>'teacher'],

            ['id'=>30, 'title'=>'Recent Activities', 'url'=>'/teacher/activities', 'parent_id'=>17, 'roles'=>'teacher'],

            // ================= Student Dashboard =================
            ['id'=>31, 'title'=>'Student Dashboard', 'url'=>'/student/dashboard', 'parent_id'=>null, 'roles'=>'student'],

            ['id'=>32, 'title'=>'My Courses / Classes', 'url'=>'/student/courses', 'parent_id'=>31, 'roles'=>'student'],
            ['id'=>33, 'title'=>'Assignments & Submissions', 'url'=>'/student/assignments', 'parent_id'=>31, 'roles'=>'student'],
            ['id'=>34, 'title'=>'Results & Progress', 'url'=>'/student/results', 'parent_id'=>31, 'roles'=>'student'],
            ['id'=>35, 'title'=>'Attendance', 'url'=>'/student/attendance', 'parent_id'=>31, 'roles'=>'student'],
            ['id'=>36, 'title'=>'Settings', 'url'=>'/student/settings', 'parent_id'=>31, 'roles'=>'student'],

            // Student Main Content
            ['id'=>37, 'title'=>'Statistics Cards', 'url'=>null, 'parent_id'=>31, 'roles'=>'student'],
            ['id'=>38, 'title'=>'Total Subjects Enrolled', 'url'=>'/student/statistics/subjects', 'parent_id'=>37, 'roles'=>'student'],
            ['id'=>39, 'title'=>'Assignments Pending', 'url'=>'/student/statistics/pending', 'parent_id'=>37, 'roles'=>'student'],
            ['id'=>40, 'title'=>'Exams Upcoming', 'url'=>'/student/statistics/exams', 'parent_id'=>37, 'roles'=>'student'],

            ['id'=>41, 'title'=>'Charts', 'url'=>null, 'parent_id'=>31, 'roles'=>'student'],
            ['id'=>42, 'title'=>'Performance Trend', 'url'=>'/student/charts/performance', 'parent_id'=>41, 'roles'=>'student'],
            ['id'=>43, 'title'=>'Attendance Record', 'url'=>'/student/charts/attendance', 'parent_id'=>41, 'roles'=>'student'],

            ['id'=>44, 'title'=>'Recent Updates', 'url'=>'/student/updates', 'parent_id'=>31, 'roles'=>'student'],

            // ================= Parent Dashboard =================
            ['id'=>45, 'title'=>'Parent Dashboard', 'url'=>'/parent/dashboard', 'parent_id'=>null, 'roles'=>'parent'],

            ['id'=>46, 'title'=>'Children’s Progress Reports', 'url'=>'/parent/progress', 'parent_id'=>45, 'roles'=>'parent'],
            ['id'=>47, 'title'=>'Attendance Records', 'url'=>'/parent/attendance', 'parent_id'=>45, 'roles'=>'parent'],
            ['id'=>48, 'title'=>'Fee Payments & History', 'url'=>'/parent/fees', 'parent_id'=>45, 'roles'=>'parent'],
            ['id'=>49, 'title'=>'Communication with Teachers', 'url'=>'/parent/communication', 'parent_id'=>45, 'roles'=>'parent'],
            ['id'=>50, 'title'=>'Settings', 'url'=>'/parent/settings', 'parent_id'=>45, 'roles'=>'parent'],

            // Parent Main Content
            ['id'=>51, 'title'=>'Statistics Cards', 'url'=>null, 'parent_id'=>45, 'roles'=>'parent'],
            ['id'=>52, 'title'=>'Children Enrolled', 'url'=>'/parent/statistics/children', 'parent_id'=>51, 'roles'=>'parent'],
            ['id'=>53, 'title'=>'Pending Fees', 'url'=>'/parent/statistics/fees', 'parent_id'=>51, 'roles'=>'parent'],
            ['id'=>54, 'title'=>'Attendance Summary', 'url'=>'/parent/statistics/attendance', 'parent_id'=>51, 'roles'=>'parent'],

            ['id'=>55, 'title'=>'Charts', 'url'=>null, 'parent_id'=>45, 'role'=>'parent'],
            ['id'=>56, 'title'=>'Child’s Performance Graph', 'url'=>'/parent/charts/performance', 'parent_id'=>55, 'roles'=>'parent'],
            ['id'=>57, 'title'=>'Attendance Overview', 'url'=>'/parent/charts/attendance', 'parent_id'=>55, 'roles'=>'parent'],

            ['id'=>58, 'title'=>'Recent Activities', 'url'=>'/parent/activities', 'parent_id'=>45, 'roles'=>'parent'],
        ]);
    }
}
