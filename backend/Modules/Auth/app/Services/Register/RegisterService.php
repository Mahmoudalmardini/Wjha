<?php

namespace Modules\Auth\Services\Register;

use Exception;
use Illuminate\Support\Str;
use Modules\Auth\Models\User;
use Modules\Auth\Models\EmailVerification;
use Spatie\Permission\Models\Role;
use Illuminate\Support\Facades\Log;
use Modules\Auth\Http\Requests\RegisterRequest;
use Modules\Auth\Mail\SendVerificationCode;
use Illuminate\Support\Facades\Mail;
use Modules\Auth\Services\Verify\VerifyEmailService;

class RegisterService implements RegisterInterface
{
    public function register(RegisterRequest $request): array
    {
        try {
            $data = $request->validated();
            
            // Remove password_confirmation as it's only for validation, not for saving
            unset($data['password_confirmation']);
            
            // Get default role if role_id is not provided
            if (!isset($data['role_id']) || empty($data['role_id'])) {
                $role = Role::where('name', 'default')->first();
                if (!$role) {
                    return [false, [], 404, __('auth::messages.role_not_found')];
                }
                $data['role_id'] = $role->id;
            }
            
            // Handle photo upload if present
            if ($request->hasFile('photo')) {
                $photo = $request->file('photo');
                $photoName = time() . '_' . $photo->getClientOriginalName();
                $photo->storeAs('public/avatars', $photoName);
                $data['avatar'] = 'avatars/' . $photoName;
            }
            
            $user = User::create($data);
            
            if ($user) {
                // Don't resend verification code - user already verified their email
                // (new VerifyEmailService())->resendVerificationCode($user->email);
            }
            
            return [true, ['user' => $user], 201, __('auth::messages.register_success')];
        } catch (Exception $e) {
            Log::error("RegisterService@register", [
                'File' => $e->getFile(),
                'Line' => $e->getLine(),
                'Message' => $e->getMessage(),
                'Trace' => $e->getTraceAsString(),
            ]);
            // Return more detailed error message for debugging
            $errorMessage = __('auth::messages.register_failed');
            if (config('app.debug')) {
                $errorMessage .= ': ' . $e->getMessage();
            }
            return [false, [], 500, $errorMessage];
        }
    }
}
