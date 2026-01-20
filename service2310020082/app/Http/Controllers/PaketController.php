<?php

namespace App\Http\Controllers;

use App\Models\Paket;
use Illuminate\Http\Request;

class PaketController extends Controller
{
    // GET /api/paket
    public function index()
    {
        return response()->json(Paket::all(), 200);
    }

    // POST /api/paket
    public function store(Request $request)
    {
        $paket = Paket::create($request->all());

        return response()->json($paket, 201);
    }

    // PUT /api/paket/{id}
    public function update(Request $request, $id)
    {
        $paket = Paket::find($id);

        if (!$paket) {
            return response()->json([
                'message' => 'Data paket tidak ditemukan'
            ], 404);
        }

        $paket->update($request->all());

        return response()->json([
            'message' => 'Data paket berhasil diubah',
            'data' => $paket
        ], 200);
    }

    // DELETE /api/paket/{id}
    public function destroy($id)
    {
        $paket = Paket::find($id);

        if (!$paket) {
            return response()->json([
                'message' => 'Data paket tidak ditemukan'
            ], 404);
        }

        $paket->delete();

        return response()->json([
            'message' => 'Data paket berhasil dihapus'
        ], 200);
    }
}
