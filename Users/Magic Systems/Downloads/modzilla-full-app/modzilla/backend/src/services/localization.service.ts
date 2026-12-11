export interface CountryLocale {
  countryCode: string;
  language: 'ar' | 'en';
  currency: string;
  symbol: string;
  usdRate: number;
}

const COUNTRY_MAP: Record<string, CountryLocale> = {
  JO: { countryCode: 'JO', language: 'ar', currency: 'JOD', symbol: 'د.أ', usdRate: 0.71 },
  SA: { countryCode: 'SA', language: 'ar', currency: 'SAR', symbol: 'ر.س', usdRate: 3.75 },
  AE: { countryCode: 'AE', language: 'ar', currency: 'AED', symbol: 'د.إ', usdRate: 3.67 },
  KW: { countryCode: 'KW', language: 'ar', currency: 'KWD', symbol: 'د.ك', usdRate: 0.31 },
  QA: { countryCode: 'QA', language: 'ar', currency: 'QAR', symbol: 'ر.ق', usdRate: 3.64 },
  EG: { countryCode: 'EG', language: 'ar', currency: 'EGP', symbol: 'ج.م', usdRate: 48.5 },
  US: { countryCode: 'US', language: 'en', currency: 'USD', symbol: '$', usdRate: 1.0 },
  GB: { countryCode: 'GB', language: 'en', currency: 'GBP', symbol: '£', usdRate: 0.79 },
  DE: { countryCode: 'DE', language: 'en', currency: 'EUR', symbol: '€', usdRate: 0.92 },
};

export function resolveLocale(countryCode?: string): CountryLocale {
  const code = (countryCode || 'JO').toUpperCase();
  return COUNTRY_MAP[code] || COUNTRY_MAP.US;
}

export function convertUsdToLocal(amountUsd: number, countryCode?: string) {
  const locale = resolveLocale(countryCode);
  return {
    amountLocal: Number((amountUsd * locale.usdRate).toFixed(2)),
    currency: locale.currency,
    symbol: locale.symbol,
    language: locale.language,
  };
}
