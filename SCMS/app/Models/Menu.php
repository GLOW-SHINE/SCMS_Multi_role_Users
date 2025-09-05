<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Menu extends Model
{

    protected $fillable = ['title', 'url', 'parent_id', 'icon', 'order', 'active'];

    public function children()
    {
        return $this->hasMany(Menu::class, 'parent_id')->with('children');
    }
    /** @use HasFactory<\Database\Factories\MenuFactory> */
   // use HasFactory;
}
