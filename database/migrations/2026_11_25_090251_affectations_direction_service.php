<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('affectations', function (Blueprint $table) {
            $table->unsignedBigInteger('id_direction')->nullable()->after('id_agent');
            $table->unsignedBigInteger('id_service')->nullable()->after('id_direction');
            $table->index('id_direction');
            $table->index('id_service');
        });

        // Reprend la direction et le service de l'agent pour les affectations
        // existantes, afin que l'historique reste lisible après la bascule vers
        // une affectation par service.
        DB::table('affectations')->update([
            'id_direction' => DB::raw('(select id_direction from agents where agents.id_agent = affectations.id_agent)'),
            'id_service' => DB::raw('(select id_service from agents where agents.id_agent = affectations.id_agent)'),
        ]);

        Schema::table('affectations', function (Blueprint $table) {
            $table->unsignedBigInteger('id_agent')->nullable()->change();
        });
    }

    public function down(): void
    {
        Schema::table('affectations', function (Blueprint $table) {
            $table->dropIndex(['id_direction']);
            $table->dropIndex(['id_service']);
            $table->dropColumn(['id_direction', 'id_service']);
        });
    }
};
