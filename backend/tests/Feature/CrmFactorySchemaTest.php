<?php

namespace Tests\Feature;

use Database\Factories\CrmCustomerFactory;
use Database\Factories\CrmInteractionFactory;
use Database\Factories\CrmTaskFactory;
use Tests\TestCase;

/**
 * The CRM factories feed enum columns. When a factory can emit a value the
 * migration's enum does not allow, inserts fail a CHECK constraint at random
 * and a different subset of CRM tests goes red on every run.
 *
 * These tests draw enough samples that an out-of-range value is effectively
 * certain to surface (200 draws; missing a 1-in-5 value has odds under 1e-19).
 */
class CrmFactorySchemaTest extends TestCase
{
    private const DRAWS = 200;

    private function sampledValues(callable $draw): array
    {
        $seen = [];
        for ($i = 0; $i < self::DRAWS; $i++) {
            $seen[$draw()] = true;
        }

        $values = array_keys($seen);
        sort($values);

        return $values;
    }

    private function assertWithinEnum(array $allowed, array $produced, string $column): void
    {
        $invalid = array_diff($produced, $allowed);

        $this->assertSame([], array_values($invalid), sprintf(
            '%s factory produced value(s) [%s] that the migration enum [%s] rejects.',
            $column,
            implode(', ', $invalid),
            implode(', ', $allowed)
        ));
    }

    public function test_customer_factory_segments_fit_the_schema_enum(): void
    {
        $this->assertWithinEnum(
            ['new', 'regular', 'loyal', 'vip'],
            $this->sampledValues(fn () => CrmCustomerFactory::new()->raw(['tenant_id' => 1])['segment']),
            'crm_customers.segment'
        );
    }

    public function test_customer_factory_sources_fit_the_schema_enum(): void
    {
        $this->assertWithinEnum(
            ['walk_in', 'online', 'referral', 'social_media', 'imported', 'other'],
            $this->sampledValues(fn () => CrmCustomerFactory::new()->raw(['tenant_id' => 1])['source']),
            'crm_customers.source'
        );
    }

    public function test_task_factory_priorities_fit_the_schema_enum(): void
    {
        $this->assertWithinEnum(
            ['low', 'medium', 'high', 'urgent'],
            $this->sampledValues(fn () => CrmTaskFactory::new()->raw(['tenant_id' => 1, 'customer_id' => 1])['priority']),
            'crm_tasks.priority'
        );
    }

    public function test_interaction_factory_types_fit_the_schema_enum(): void
    {
        $this->assertWithinEnum(
            ['note', 'call', 'email', 'consultation', 'order', 'appointment', 'support_chat', 'other'],
            $this->sampledValues(fn () => CrmInteractionFactory::new()->raw(['tenant_id' => 1, 'customer_id' => 1])['type']),
            'crm_interactions.type'
        );
    }
}
