<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Category;

class CategorySeeder extends Seeder
{
    public function run(): void
    {
        Category::insert([

            [
                'nama_kategori' => 'Pecel Sayur',
                'gambar' => 'pecel.jpg',
                'deskripsi' => 'Aneka pecel sayur',
                'created_at' => now(),
                'updated_at' => now()
            ],

            [
                'nama_kategori' => 'Minuman',
                'gambar' => 'minuman.jpg',
                'deskripsi' => 'Minuman segar',
                'created_at' => now(),
                'updated_at' => now()
            ],

            [
                'nama_kategori' => 'Snack',
                'gambar' => 'snack.jpg',
                'deskripsi' => 'Snack pendamping',
                'created_at' => now(),
                'updated_at' => now()
            ],

            [
                'nama_kategori' => 'Paket',
                'gambar' => 'paket.jpg',
                'deskripsi' => 'Paket hemat',
                'created_at' => now(),
                'updated_at' => now()
            ],

            [
                'nama_kategori' => 'Tambahan',
                'gambar' => 'tambahan.jpg',
                'deskripsi' => 'Extra topping',
                'created_at' => now(),
                'updated_at' => now()
            ]

        ]);
    }
}