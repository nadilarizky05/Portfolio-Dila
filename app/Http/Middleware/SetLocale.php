<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

/**
 * Bahasa dipilih lewat URL (?lang=id), Inggris jadi default. Sengaja tidak pakai
 * cookie/session supaya tiap bahasa punya URL sendiri dan tetap aman di-cache CDN.
 */
class SetLocale
{
    public function handle(Request $request, Closure $next): Response
    {
        $locale = $request->query('lang') === 'id' ? 'id' : 'en';
        app()->setLocale($locale);

        $response = $next($request);

        // Link internal (diawali "/") membawa bahasa yang sedang dipilih.
        if ($locale === 'id' && is_string($response->getContent())) {
            $response->setContent(preg_replace('#href="(/(?!/)[^"?\#]*)"#', 'href="$1?lang=id"', $response->getContent()));
        }

        return $response;
    }
}
