<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Category extends Model
{
    use HasFactory;

    protected $fillable = [
        'nama_kategori',
        'gambar',
        'deskripsi'
    ];

    public function menus()
    {
        return $this->hasMany(Menu::class);
    }
}