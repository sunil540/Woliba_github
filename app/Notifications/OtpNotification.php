<?php

namespace App\Notifications;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class OtpNotification extends Notification
{
    use Queueable;

    protected $otp;

    /**
     * Create a new notification instance.
     */
    public function __construct(string $otp)
    {
        $this->otp = $otp;
    }

    /**
     * Get the notification's delivery channels.
     */
    public function via($notifiable): array
    {
        return ['mail']; // Email ke through bhejna hai
    }

    /**
     * Get the mail representation of the notification.
     */
    public function toMail($notifiable): MailMessage
    {
        return (new MailMessage)
            ->subject('Your One Time Password (OTP)')
            ->greeting('Hello ' . ($notifiable->first_name ?? 'User') . ',')
            ->line('Here is your OTP code:')
            ->line('**' . $this->otp . '**')
            ->line('This OTP is valid for 5 minutes.')
            ->line('If you did not request this, please ignore the email.');
    }
}
