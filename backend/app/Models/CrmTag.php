<?php

namespace App\Models;

use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;

class CrmTag extends Model
{
    use HasFactory, BelongsToTenant;

    protected $fillable = [
        'tenant_id',
        'name',
        'color',
        'description',
    ];

    public function customers(): BelongsToMany
    {
        return $this->belongsToMany(CrmCustomer::class, 'crm_customer_tag', 'tag_id', 'customer_id');
    }
}
