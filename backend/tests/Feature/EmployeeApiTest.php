<?php

namespace Tests\Feature;

use App\Models\Employee;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class EmployeeApiTest extends TestCase
{
    use RefreshDatabase;

    private function flagFor(array $attrs): bool
    {
        $e = Employee::factory()->create($attrs);
        $res = $this->getJson('/api/employees')->assertOk();
        return collect($res->json('data'))->firstWhere('id', $e->id)['is_highlighted'];
    }

    public function test_active_over_five_years_is_highlighted(): void
    {
        $this->assertTrue($this->flagFor(['joining_date' => today()->subYears(5)->subDay()]));
    }

    public function test_long_serving_active_is_highlighted(): void
    {
        $this->assertTrue($this->flagFor(['joining_date' => today()->subYears(10)]));
    }

    public function test_exactly_five_years_is_not_highlighted(): void
    {
        $this->assertFalse($this->flagFor(['joining_date' => today()->subYears(5)]));
    }

    public function test_active_under_five_years_is_not_highlighted(): void
    {
        $this->assertFalse($this->flagFor(['joining_date' => today()->subYears(2)]));
    }

    public function test_inactive_over_five_years_is_not_highlighted(): void
    {
        $this->assertFalse($this->flagFor(['joining_date' => today()->subYears(9), 'status' => 'inactive']));
    }

    public function test_lists_all_employees(): void
    {
        Employee::factory()->count(3)->create();
        $this->getJson('/api/employees')->assertOk()->assertJsonCount(3, 'data');
    }
}
