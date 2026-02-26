import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App.tsx'
import './globals.css'
import { I18nextProvider } from 'react-i18next';
import i18n from './i18n.ts';
import {
    RainbowKitProvider,
    getDefaultWallets
} from '@rainbow-me/rainbowkit';
import {
    configureChains,
    createConfig,
    WagmiConfig
} from 'wagmi';
import { localhost } from 'wagmi/chains';
import { publicProvider } from 'wagmi/providers/public';

const { chains, publicClient } = configureChains(
    [localhost],
    [publicProvider()]
);

const { connectors } = getDefaultWallets({
    appName: 'UmmahLeads',
    chains
});

const wagmiConfig = createConfig({
    autoConnect: true,
    connectors,
    publicClient
});

ReactDOM.createRoot(document.getElementById('root')!).render(
    <React.StrictMode>
        <WagmiConfig config={wagmiConfig}>
            <RainbowKitProvider chains={chains}>
                <I18nextProvider i18n={i18n}>
                    <App />
                </I18nextProvider>
            </RainbowKitProvider>
        </WagmiConfig>
    </React.StrictMode>,
)
