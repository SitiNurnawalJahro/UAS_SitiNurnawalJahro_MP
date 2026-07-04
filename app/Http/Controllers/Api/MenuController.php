<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Menu;
use Illuminate\Http\Request;

class MenuController extends Controller
{
    public function index()
    {
        return response()->json([
            'success' => true,
            'data' => Menu::with('category')->latest()->get()
        ]);
    }

    public function store(Request $request)
    {
        $request->validate([
            'category_id' => 'required|exists:categories,id',
            'nama_menu' => 'required|max:100',
            'harga' => 'required|numeric',
            'stok' => 'required|integer',
            'status' => 'required',
            'gambar' => 'nullable|string',
            'deskripsi' => 'nullable|string'
        ]);

        $menu = Menu::create($request->all());

        return response()->json([
            'success' => true,
            'message' => 'Menu berhasil ditambahkan',
            'data' => $menu
        ], 201);
    }

    public function show(Menu $menu)
    {
        return response()->json([
            'success' => true,
            'data' => $menu->load('category')
        ]);
    }

    public function update(Request $request, Menu $menu)
    {
        $request->validate([
            'category_id' => 'required|exists:categories,id',
            'nama_menu' => 'required|max:100',
            'harga' => 'required|numeric',
            'stok' => 'required|integer',
            'status' => 'required',
            'gambar' => 'nullable|string',
            'deskripsi' => 'nullable|string'
        ]);

        $menu->update($request->all());

        return response()->json([
            'success' => true,
            'message' => 'Menu berhasil diupdate',
            'data' => $menu
        ]);
    }

    public function destroy(Menu $menu)
    {
        $menu->delete();

        return response()->json([
            'success' => true,
            'message' => 'Menu berhasil dihapus'
        ]);
    }
}