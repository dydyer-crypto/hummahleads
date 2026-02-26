import type { Config } from 'tailwindcss'

export default {
    content: [
        "./index.html",
        "./src/**/*.{js,ts,jsx,tsx}",
    ],
    theme: {
        extend: {
            animation: {
                'glass': 'glass 2s ease-in-out infinite alternate',
            },
            backdropBlur: {
                xs: '2px',
            },
            fontFamily: {
                'whatsapp': ['WhatsApp', 'sans-serif'],
            },
        },
    },
    plugins: [],
    darkMode: 'class',
} satisfies Config