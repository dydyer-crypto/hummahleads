import { ConnectButton } from '@rainbow-me/rainbowkit';
import { useTranslation } from 'react-i18next';

export default function App() {
    const { t, i18n } = useTranslation();

    return (
        <div className="min-h-screen bg-gradient-to-br from-emerald-400 to-teal-500 p-8 text-white">
            <header className="glassmorphism p-6 mb-8 rounded-2xl max-w-4xl mx-auto">
                <div className="flex justify-between items-center mb-4">
                    <h1 className="text-4xl font-bold flex items-center">
                        <svg className="w-12 h-12 mr-4" fill="currentColor" viewBox="0 0 20 20">
                            <path d="M10 2L3 7v11a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V7l-7-5z" />
                        </svg>
                        UmmahLeads
                    </h1>
                    <div className="flex items-center space-x-4">
                        <ConnectButton />
                        <select
                            onChange={(e) => i18n.changeLanguage(e.target.value)}
                            className="p-2 rounded bg-white/20 backdrop-blur text-white"
                        >
                            <option value="en">EN</option>
                            <option value="fr">FR</option>
                            <option value="ar">AR</option>
                        </select>
                    </div>
                </div>
            </header>
            <main className="max-w-4xl mx-auto space-y-8">
                <div className="glassmorphism p-8 rounded-2xl">
                    <h2 className="text-3xl font-bold mb-4">{t('dashboard')}</h2>
                    <p className="text-xl">Écosystème complet UmmahLeads OIC-57</p>
                    <div className="grid md:grid-cols-3 gap-6 mt-8">
                        <div className="glassmorphism p-6 rounded-xl">
                            <h3>Smart Contracts</h3>
                            <p>6 contrats déployés localhost:8545</p>
                        </div>
                        <div className="glassmorphism p-6 rounded-xl">
                            <h3>Frontend React</h3>
                            <p>8 pages Tailwind glassmorphism</p>
                        </div>
                        <div className="glassmorphism p-6 rounded-xl">
                            <h3>Docker Ready</h3>
                            <p>PolygonEdge + n8n + Qwen</p>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    );
}