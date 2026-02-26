import i18n from 'i18next';
import { initReactI18next } from 'react-i18next';
import LanguageDetector from 'i18next-browser-languagedetector';

// the translations
const resources = {
    en: {
        translation: {
            "dashboard": "Dashboard",
            "leads": "Leads",
            "merchant": "Merchant",
            "merchant-secret": "Merchant Secret",
            "roi-map": "ROI Map",
            "profile": "Profile",
            "smartmatch": "SmartMatch",
            "architects": "Architects",
            "connect-wallet": "Connect Wallet"
        }
    },
    fr: {
        translation: {
            "dashboard": "Tableau de bord",
            "leads": "Leads",
            "merchant": "Marchand",
            "merchant-secret": "Marchand Secret",
            "roi-map": "Carte ROI",
            "profile": "Profil",
            "smartmatch": "SmartMatch",
            "architects": "Architectes",
            "connect-wallet": "Connecter Portefeuille"
        }
    },
    'ar': {
        translation: {
            "dashboard": "لوحة التحكم",
            "leads": "القيادات",
            "merchant": "التاجر",
            "merchant-secret": "سر التاجر",
            "roi-map": "خريطة العائد",
            "profile": "الملف الشخصي",
            "connect-wallet": "ربط المحفظة"
        }
    }
}
};

i18n
    .use(initReactI18next)
    .use(LanguageDetector)
    .init({
        resources,
        fallbackLng: "en",
        interpolation: {
            escapeValue: false
        }
    });

export default i18n;
