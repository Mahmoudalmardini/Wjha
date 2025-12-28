<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\App;
use Illuminate\Support\Facades\Log;
use App\Http\Controllers\Controller;
use App\Response\AppResponse;


class SetLocale
{
    public function handle(Request $request, Closure $next)
    {

        Log::info('SetLocale is work...!');
        $locale = $request->header('Accept-Language');

        if (!$locale) {
            $locale = $request->query('lang');
        }

        if (!$locale && session()->has('locale')) {
            $locale = session('locale');
        }

        // Extract language code from Accept-Language header
        // Browsers send formats like "en-US", "ar-SA", "en-US,en;q=0.9", etc.
        if ($locale) {
            // Take only the first part before comma or semicolon
            $locale = explode(',', $locale)[0];
            $locale = explode(';', $locale)[0];
            $locale = explode('-', $locale)[0]; // Extract just "en" from "en-US"
            $locale = trim(strtolower($locale)); // Normalize to lowercase
        }

        $supported = ['en', 'ar'];
        
        // Default to 'en' if no locale provided or unsupported locale
        if (!$locale || !in_array($locale, $supported)) {
            $locale = 'en'; // Default to English instead of returning error
        }

        App::setLocale($locale);

        return $next($request);
    }
}
