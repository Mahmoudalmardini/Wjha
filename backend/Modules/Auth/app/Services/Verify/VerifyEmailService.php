<?php

namespace Modules\Auth\Services\Verify;

use Modules\Auth\Models\EmailVerification;
use Modules\Auth\Models\User;
use Exception;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Carbon;
use Modules\Auth\Http\Requests\VerifyEmailRequest;
use Illuminate\Support\Facades\Log;
use Modules\Auth\Mail\Sendverificationcode;

class VerifyEmailService implements VerifyEmailInterface
{
    /**
     * التحقق من صحة رمز التحقق المرسل إلى البريد الإلكتروني.
     * Works for both registration (user doesn't exist) and email verification (user exists).
     */
    public function verify(VerifyEmailRequest $request): array
    {
        try {
            $email = $request->email;
            $code = $request->code;

            // 🔍 البحث عن الكود والتحقق من صلاحيته
            $verification = EmailVerification::where([
                'email' => $email,
                'code' => $code,
            ])->where('expires_at', '>', Carbon::now())->first();

            if (!$verification) {
                return [
                    false,
                    [],
                    400,
                    __('auth::messages.invalid_or_expired_code')
                ];
            }

            // 🧍‍♂️ التحقق من وجود المستخدم (اختياري - للتحقق من البريد للمستخدمين الموجودين)
            $user = User::where('email', $email)->first();
            if ($user) {
                // ✅ تحديث حالة تأكيد الحساب للمستخدم الموجود
                $user->update(['confirmed_at' => now()]);
            }
            // إذا لم يكن المستخدم موجودًا، هذا يعني أنه في عملية التسجيل
            // وسيتم إنشاء الحساب لاحقًا في خطوة completeRegistration

            // 🧹 حذف الكود بعد نجاح التحقق
            $verification->delete();
            return [
                true,
                [],
                201,
                __('auth::messages.email_verified_successfully')
            ];
        } catch (Exception $e) {
            Log::error('VerifyEmailService@verify', [
                'Message' => $e->getMessage(),
                'File' => $e->getFile(),
                'Line' => $e->getLine(),
            ]);
            return [
                false,
                [],
                500,
                __('auth::messages.verification_failed')
            ];
        }
    }

    /**
     * إعادة إرسال رمز التحقق إلى البريد الإلكتروني.
     * Works for both registration (user doesn't exist) and resending (user exists).
     */
    public function resendVerificationCode(string $email): array
    {
        try {
            // 🔢 إنشاء رمز تحقق جديد
            $code = rand(100000, 999999);

            // Delete any existing verification codes for this email
            EmailVerification::where('email', $email)->delete();

            // Create new verification code
            EmailVerification::create([
                'email' => $email,
                'code' => $code,
                'expires_at' => now()->addMinutes(10),
            ]);

            // ✉️ إرسال البريد الإلكتروني
            Mail::to($email)->queue(new Sendverificationcode($code, $email));
            return [
                true,
                [],
                201,
                __('auth::messages.verification_code_sent')
            ];
        } catch (Exception $e) {
            Log::error('VerifyEmailService@resendVerificationCode', [
                'Message' => $e->getMessage(),
                'File' => $e->getFile(),
                'Line' => $e->getLine(),
            ]);
            return [
                false,
                [],
                500,
                __('auth::messages.failed_to_send_code')
            ];
        }
    }
}
