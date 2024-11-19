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
        Schema::create('approve_non_approve_food', function (Blueprint $table) {
            $table->id();
            $table->foreignId('program_id')->constrained('manage_programs')->onDelete('cascade'); 
            $table->string('food_name');
            $table->foreignId('food_category_id')->constrained('food_categories')->onDelete('cascade'); 
            $table->string('approval_status');
            $table->enum('status', ['Active', 'Inactive'])->default('Inactive'); 
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('approve_non_approve_food');
    }
};
