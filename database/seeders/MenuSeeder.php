<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Menu;

class MenuSeeder extends Seeder
{
    public function run(): void
    {

        Menu::insert([

            [
                'category_id'=>1,
                'nama_menu'=>'Pecel Sayur Original',
                'harga'=>10000,
                'stok'=>100,
                'gambar'=>'pecel1.jpg',
                'deskripsi'=>'Pecel original',
                'status'=>1,
                'created_at'=>now(),
                'updated_at'=>now()
            ],

            [
                'category_id'=>1,
                'nama_menu'=>'Pecel Komplit',
                'harga'=>13000,
                'stok'=>100,
                'gambar'=>'pecel2.jpg',
                'deskripsi'=>'Pecel + nasi + tahu + tempe',
                'status'=>1,
                'created_at'=>now(),
                'updated_at'=>now()
            ],

            [
                'category_id'=>2,
                'nama_menu'=>'Es Teh',
                'harga'=>5000,
                'stok'=>100,
                'gambar'=>'esteh.jpg',
                'deskripsi'=>'Es teh manis',
                'status'=>1,
                'created_at'=>now(),
                'updated_at'=>now()
            ],

            [
                'category_id'=>2,
                'nama_menu'=>'Es Jeruk',
                'harga'=>7000,
                'stok'=>100,
                'gambar'=>'jeruk.jpg',
                'deskripsi'=>'Es jeruk segar',
                'status'=>1,
                'created_at'=>now(),
                'updated_at'=>now()
            ],

            [
                'category_id'=>3,
                'nama_menu'=>'Bakwan',
                'harga'=>2000,
                'stok'=>100,
                'gambar'=>'bakwan.jpg',
                'deskripsi'=>'Bakwan goreng',
                'status'=>1,
                'created_at'=>now(),
                'updated_at'=>now()
            ]

        ]);

    }
}