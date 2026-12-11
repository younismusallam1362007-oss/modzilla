import dotenv from 'dotenv';
dotenv.config();

export const config = {
  port: Number(process.env.PORT || 8080),
  databaseUrl: process.env.DATABASE_URL || '',
  liveGiftCommissionRate: Number(process.env.LIVE_GIFT_COMMISSION_RATE || 0.25),
  storeDefaultProfitMargin: Number(process.env.STORE_DEFAULT_PROFIT_MARGIN || 0.20),
  agoraAppId: process.env.AGORA_APP_ID || '',
  agoraAppCertificate: process.env.AGORA_APP_CERTIFICATE || '',
  geminiApiKey: process.env.GEMINI_API_KEY || '',
};
