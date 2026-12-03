<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;

class EmployeeFactory extends Factory
{
    public function definition(): array
    {
        return [
            'name' => fake()->name(),
            'email' => fake()->unique()->safeEmail(),
            'department' => fake()->randomElement(['Engineering', 'Sales', 'HR', 'Finance']),
            'designation' => fake()->jobTitle(),
            'joining_date' => today()->subYears(2)->toDateString(),
            'status' => 'active',
        ];
    }
}
