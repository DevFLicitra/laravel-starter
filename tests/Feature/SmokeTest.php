<?php

namespace Tests\Feature;

use Tests\TestCase;

class SmokeTest extends TestCase
{
    public function test_homepage_is_ok(): void
    {
        $this->get('/')->assertStatus(200);
    }
}