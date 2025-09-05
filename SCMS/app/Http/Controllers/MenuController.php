<?php

namespace App\Http\Controllers;

use App\Models\Menu;
use Illuminate\Http\Request;

class MenuController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    // App\Http\Controllers\AdminController.php
    
    public function sidebar()
    {
        $menus = \App\Models\Menu::whereNull('parent_id')
                    ->with('children')   // child relation eager load
                    ->get();

        return view('admin.sidebar', compact('menus'));
    }


    public function index()
    {
        $role = Auth::user()->role; // ধরে নিলাম users টেবিলে role আছে
        
        $menus = Menu::with('children')
                    ->where('role', $role)        // শুধু ওই role-এর menu আনবে
                    ->orWhereNull('role')         // চাইলে common menu থাকলে দেখাবে
                    ->get();

        return view('dashboard.index', compact('menus'));
    }
    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        //
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //
    }

    /**
     * Display the specified resource.
     */
    public function show(Menu $menu)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Menu $menu)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Menu $menu)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Menu $menu)
    {
        //
    }
}
