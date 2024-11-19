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
        Schema::create('fitzone_sessions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('fitzone_id')->constrained('fitzones')->onDelete('cascade'); 
            $table->foreignId('workoutcat_id')->constrained('work_out_sessions')->onDelete('cascade'); 
            $table->string('title');
            $table->text('description');
            $table->string('video');
            $table->enum('status', ['Active', 'Inactive'])->default('Inactive'); 
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('fitzone_sessions');
    }
};
