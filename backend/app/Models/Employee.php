<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Employee extends Model
{
    use HasFactory;

    public const SERVICE_THRESHOLD_YEARS = 5;

    protected $fillable = ['name', 'email', 'department', 'designation', 'joining_date', 'status'];

    protected $casts = ['joining_date' => 'date'];

    public function isActive(): bool
    {
        return $this->status === 'active';
    }

    /** Whole completed years since joining. */
    public function yearsOfService(): int
    {
        return (int) $this->joining_date->diffInYears(today(), true);
    }

    /** Active AND strictly more than 5 years of service. */
    public function isHighlighted(): bool
    {
        return $this->isActive()
            && $this->joining_date->lt(today()->subYears(self::SERVICE_THRESHOLD_YEARS));
    }
}
