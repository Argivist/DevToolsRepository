import React from 'react';

// Import Project context
import { ThemeProvider } from '../../styles/context/ThemeContext';

// provider list
const Providers = [ThemeProvider];

const ContextProvider = ({children}: {children: React.ReactNode}) => {
    return (
        <>
            {Providers.map((Provider, index) => (
                <Provider key={index}>
                    {children}
                </Provider>
            ))}
        </>
    );
};

// UniversalProvider to wrap all other providers
export const UniversalProvider = ({children}: {children: React.ReactNode}) => {
    return (
        <ContextProvider>
            {children}
        </ContextProvider>
    );
}