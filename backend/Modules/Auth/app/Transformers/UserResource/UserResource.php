<?php

namespace Modules\Auth\Transformers\UserResource;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Http\Resources\Json\JsonResource;
use Modules\Auth\Responce\Permission\PermissionNameResponce;

class UserResource extends JsonResource
{
    private $policies;
    /**
     * Transform the resource into an array.
     */
    public function toArray(Request $request): array
    {
        $this->policies = config('role_policy.policy');

        if (is_array($this->resource) && isset($this->resource['user'])) {
            $user = $this->resource['user'];

            // User can be either an Eloquent model or an array
            // Use object syntax for Eloquent models, array syntax for arrays
            $userId = is_object($user) ? $user->id : ($user['id'] ?? null);
            $firstName = is_object($user) ? $user->first_name : ($user['first_name'] ?? '');
            $lastName = is_object($user) ? $user->last_name : ($user['last_name'] ?? '');
            $email = is_object($user) ? $user->email : ($user['email'] ?? '');
            $phone = is_object($user) ? $user->phone : ($user['phone'] ?? '');
            $avatar = is_object($user) ? $user->avatar : ($user['avatar'] ?? null);

            // Get role - use object syntax for relationships on Eloquent models
            $roleData = null;
            if (is_object($user) && $user->relationLoaded('role') && $user->role) {
                $roleData = [
                    'id' => $user->role->id ?? null,
                    'name' => $user->role->name ?? null,
                    'name_ar' => $user->role->name_ar ?? null,
                    'name_en' => $user->role->name_en ?? null,
                    'policy' => array_search($user->role->policy ?? null, $this->policies, true),
                    'permissions' => $user->relationLoaded('permissions')
                        ? (new PermissionNameResponce($user->role->permissions->all()))->data
                        : [],
                ];
            } elseif (is_array($user) && isset($user['role'])) {
                $role = $user['role'];
                $roleData = [
                    'id' => $role['id'] ?? null,
                    'name' => $role['name'] ?? null,
                    'name_ar' => $role['name_ar'] ?? null,
                    'name_en' => $role['name_en'] ?? null,
                    'policy' => array_search($role['policy'] ?? null, $this->policies, true),
                    'permissions' => isset($role['permissions'])
                        ? (new PermissionNameResponce($role['permissions']->all()))->data
                        : [],
                ];
            }

            $data = [
                'id' => $userId,
                'first_name' => $firstName,
                'last_name' => $lastName,
                'full_name' => trim("$firstName $lastName"),
                'email' => $email,
                'phone' => $phone,
                'role' => $roleData ?? [
                    'id' => null,
                    'name' => null,
                    'name_ar' => null,
                    'name_en' => null,
                    'policy' => null,
                    'permissions' => [],
                ],
                'avatar' => $avatar ? url(Storage::url($avatar)) : null,
            ];

            if (isset($this->resource['token'])) {
                $data['token'] = $this->resource['token'];
            }

            if (isset($this->resource['token_type'])) {
                $data['token_type'] = $this->resource['token_type'];
            }

            return $data;
        }
        return [
            'id' => $this->id,
            'first_name' => $this->first_name,
            'last_name' => $this->last_name,
            'full_name' => trim("{$this->first_name} {$this->last_name}"),
            'email' => $this->email,
            'phone' => $this->phone,
            'avatar' => $this->avatar ? url(Storage::url($this->avatar)) : null,
            'role' => $this->when($this->relationLoaded('role'), function () {
                return [
                    'id' => $this->role->id,
                    'name' => $this->role->name,
                    'name_ar' => $this->role->name_ar,
                    'name_en' => $this->role->name_en,
                    'policy' => array_search($this->role->policy, $this->policies, true),
                    'permissions' => $this->relationLoaded('permissions')
                        ? (new PermissionNameResponce($this->role->permissions->all()))->data
                        : [],
                ];
            }),
            'token' => $this->when(isset($this->token), $this->token),
        ];
    }
}
