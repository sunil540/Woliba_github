<?php

namespace App\Notifications;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class MagicLinkNotification extends Notification
{
    use Queueable;

    protected $token;

    public function __construct(string $token)
    {
        $this->token = $token;
    }

    public function via($notifiable)
    {
        return ['mail']; // email ke through bhejna hai
    }

    public function toMail($notifiable)
    {
        $url = url('/api/magic-link/user?token=' . $this->token);

        return (new MailMessage)
            ->subject('Your Magic Login Link')
            ->greeting('Hello ' . $notifiable->first_name . ',')
            ->line('Click the button below to log in to the platform:')
            ->action('Login with Magic Link', $url)
            ->line('This link will expire in 30 minutes.')
            ->line('If you did not request this, you can safely ignore this email.');
    }
}
