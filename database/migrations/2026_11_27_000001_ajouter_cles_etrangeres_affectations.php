<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Les colonnes ajoutées par la migration du 25/11 n'avaient que des index.
     * On les rattache aux référentiels : une direction ou un service utilisé
     * par une affectation ne peut pas être supprimé tant qu'elle l'est.
     */
    public function up(): void
    {
        Schema::table('affectations', function (Blueprint $table) {
            $table->foreign('id_direction')->references('id_direction')->on('directions')->restrictOnDelete();
            $table->foreign('id_service')->references('id_service')->on('services')->restrictOnDelete();
        });
    }

    public function down(): void
    {
        Schema::table('affectations', function (Blueprint $table) {
            $table->dropForeign(['id_direction']);
            $table->dropForeign(['id_service']);
        });
    }
};
