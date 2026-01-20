<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

use App\Http\Controllers\PenjualController;
use App\Http\Controllers\PaketController;

Route::apiResource('penjual', PenjualController::class);
Route::apiResource('paket', PaketController::class); 