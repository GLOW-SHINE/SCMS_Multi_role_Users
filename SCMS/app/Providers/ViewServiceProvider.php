<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;

use Illuminate\Support\Facades\View;

use App\Models\Menu;



class ViewServiceProvider extends ServiceProvider
{
    /**
     * Register services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap services.
     */
    public function boot(): void
    {
        // Sidebar view composer
        View::composer('layouts.sidebar', function ($view) {
            $menus = Menu::whereNull('parent_id')
                ->with('children')
                ->orderBy('id')
                ->get();

            $view->with('menus', $menus);
        });
    }
}
