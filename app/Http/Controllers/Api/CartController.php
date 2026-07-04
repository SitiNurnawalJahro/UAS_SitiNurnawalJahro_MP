<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Cart;
use App\Models\Menu;
use Illuminate\Http\Request;

class CartController extends Controller
{
    // Menampilkan isi keranjang user
    public function index(Request $request)
    {
        $cart = Cart::with('menu')
            ->where('user_id', $request->user()->id)
            ->get();

        return response()->json([
            'success' => true,
            'data' => $cart
        ]);
    }

    // Menambahkan menu ke keranjang
    public function store(Request $request)
    {
        $request->validate([
            'menu_id' => 'required|exists:menus,id',
            'qty' => 'required|integer|min:1'
        ]);

        $menu = Menu::findOrFail($request->menu_id);

        $subtotal = $menu->harga * $request->qty;

        $cart = Cart::create([
            'user_id' => $request->user()->id,
            'menu_id' => $menu->id,
            'qty' => $request->qty,
            'subtotal' => $subtotal
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Menu berhasil ditambahkan ke keranjang',
            'data' => $cart
        ], 201);
    }

    // Detail item keranjang
    public function show(Cart $cart)
    {
        return response()->json([
            'success' => true,
            'data' => $cart->load('menu')
        ]);
    }

    // Mengubah jumlah item
    public function update(Request $request, Cart $cart)
    {
        $request->validate([
            'qty' => 'required|integer|min:1'
        ]);

        $subtotal = $cart->menu->harga * $request->qty;

        $cart->update([
            'qty' => $request->qty,
            'subtotal' => $subtotal
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Keranjang berhasil diupdate',
            'data' => $cart
        ]);
    }

    // Menghapus item keranjang
    public function destroy(Cart $cart)
    {
        $cart->delete();

        return response()->json([
            'success' => true,
            'message' => 'Item berhasil dihapus dari keranjang'
        ]);
    }
}