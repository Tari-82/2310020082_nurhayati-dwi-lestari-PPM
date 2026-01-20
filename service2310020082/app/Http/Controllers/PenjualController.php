<?php

namespace App\Http\Controllers;

use App\Models\Penjual;
use Illuminate\Http\Request;

class PenjualController extends Controller
{
    // GET
    public function index()
    {
        return response()->json(Penjual::all());
    }

    // POST
    public function store(Request $request)
    {
        $penjual = Penjual::create($request->all());
        return response()->json($penjual, 201);
    }

    // PUT (INI YANG KURANG)
    public function update(Request $request, $id)
    {
        $penjual = Penjual::find($id);

        if (!$penjual) {
            return response()->json(['message' => 'Data tidak ditemukan'], 404);
        }

        $penjual->update([
            'nama_penjual' => $request->nama_penjual,
            'telp' => $request->telp,
            'alamat' => $request->alamat,
        ]);

        return response()->json($penjual);
    }

    // DELETE
    public function destroy($id)
    {
        $penjual = Penjual::find($id);

        if (!$penjual) {
            return response()->json(['message' => 'Data tidak ditemukan'], 404);
        }

        $penjual->delete();
        return response()->json(['message' => 'Data berhasil dihapus']);
    }
}
