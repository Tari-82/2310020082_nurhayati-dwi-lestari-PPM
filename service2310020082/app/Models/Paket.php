<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Paket extends Model
{
    use HasFactory;

    protected $table = 'pakets';

    protected $primaryKey = 'Paket_ID';

    protected $fillable = [
        'Harga',
        'ID_Penjual',
        'jenis',
    ];
}
