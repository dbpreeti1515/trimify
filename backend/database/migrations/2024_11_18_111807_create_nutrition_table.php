<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('nutrition', function (Blueprint $table) {
            $table->id();
            
            $table->string('nutrition_title');
            $table->string('nutri_img_url');
            $table->text('nutri_description');
            $table->string('protein_in_gm');
            $table->string('carbs_in_gm');
            $table->string('calories_in_gm');
            $table->string('fats_in_gm');
            $table->enum('status', ['Active', 'Inactive'])->default('Inactive'); 
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('nutrition');
    }
};
