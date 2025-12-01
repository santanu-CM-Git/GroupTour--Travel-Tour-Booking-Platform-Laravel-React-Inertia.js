<?php

return [
    'booking_confirm' => [
        'customer' => [
            'title' => 'Booking Confirmed',
            'body' => 'Hey! Successfully Booking on :date with :agent_name for :package_name at :package_location'
        ],
        'agent' => [
            'title' => 'New Booking Received',
            'body' => 'Hey! Congratulation A New Booking Comming to Your Account on :date with :customer_name for :package_name at :package_location'
        ]
    ],

    'refund' => [
        'customer' => [
            'title' => 'Refund Confirmed',
            'body' => 'Hey! Refund Confirmed with :agent_name for :package_name at :package_location'
        ],
        'agent' => [
            'title' => 'Booking has been cancelled',
            'body' => 'Hey! Refund Confirmed with :customer_name for :package_name at :package_location'
        ]
    ],

    'reject' => [
        'customer' => [
            'title' => 'Rejected & Refund Booking',
            'body' => 'Hey! Refund Confirmed with :agent_name for :package_name at :package_location'
        ],
        'agent' => [
            'title' => 'Rejected & Refund Booking',
            'body' => 'Hey! Refund Confirmed with :customer_name for :package_name at :package_location'
        ]
    ],

    'accept' => [
        'customer' => [
            'title' => 'Booking Accepted',
            'body' => 'Hey! Booking is Confirmed by :agent_name for :package_name at :package_location'
        ],
        'agent' => [
            'title' => 'Booking Accepted',
            'body' => 'Hey! Booking is Confirmed with :customer_name for :package_name at :package_location'
        ]
    ],

    'booking_Reminder' => [
        'customer' => [
            'title' => 'Booking Reminder',
            'body' => 'Hey! Just a reminder — your booking for :package_name at :package_location starts on :date.'
        ]
    ],

    'conversation_switch' => [
        'title' => 'Connection Request',
        'body' => ':name wants to :conversation with you'
    ],
    
    'message_send' => [
        'title' => 'Message Sent',
        'body' => ':name sent you a message'
    ]

];

