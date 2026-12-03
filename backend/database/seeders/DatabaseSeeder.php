<?php

namespace Database\Seeders;

use App\Models\Employee;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        // Dates are relative to today so the demo stays correct over time.
        $rows = [
            ['Asha Rao',     'Engineering', 'Lead Engineer',     today()->subYears(8),               'active'],   // green
            ['Vikram Shah',  'Finance',     'Senior Accountant', today()->subYears(6)->subMonths(2), 'active'],   // green
            ['Meera Iyer',   'Sales',       'Account Manager',   today()->subYears(5)->subDay(),     'active'],   // green (5y + 1 day)
            ['Karan Patel',  'HR',          'HR Executive',      today()->subYears(5),               'active'],   // boundary: NOT green
            ['Divya Nair',   'Engineering', 'Developer',         today()->subYears(3),               'active'],
            ['Rohit Menon',  'Sales',       'Associate',         today()->subMonths(4),              'active'],
            ['Sanjay Gupta', 'Engineering', 'Architect',         today()->subYears(9),               'inactive'], // inactive: NOT green
            ['Neha Kapoor',  'HR',          'Recruiter',         today()->subYears(7),               'inactive'],
        ];

        foreach ($rows as [$name, $dept, $role, $date, $status]) {
            Employee::create([
                'name' => $name,
                'email' => strtolower(str_replace(' ', '.', $name)) . '@zylu.test',
                'department' => $dept,
                'designation' => $role,
                'joining_date' => $date->toDateString(),
                'status' => $status,
            ]);
        }
    }
}
