import { config } from '../config/env';

export interface GiftSplitResult {
  grossUsd: number;
  commissionRate: number;
  platformCommissionUsd: number;
  creatorNetUsd: number;
}

export function calculateGiftSplit(grossUsd: number): GiftSplitResult {
  const rate = config.liveGiftCommissionRate; // Default 25%
  const platformCommissionUsd = Number((grossUsd * rate).toFixed(2));
  const creatorNetUsd = Number((grossUsd - platformCommissionUsd).toFixed(2));
  return {
    grossUsd,
    commissionRate: rate,
    platformCommissionUsd,
    creatorNetUsd,
  };
}
