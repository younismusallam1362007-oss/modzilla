import { Router } from 'express';
import { v4 as uuidv4 } from 'uuid';
import { curateProductWithAI } from '../services/ai-store.service';
import { convertUsdToLocal } from '../services/localization.service';

export const storeRouter = Router();

const productsMemory: any[] = [
  {
    id: 'prod-1',
    sourcePlatform: 'alibaba',
    titleEn: 'Forged Carbon Fiber Rear Wing GT Style',
    titleAr: 'جناح خلفي كاربون فايبر رياضي GT',
    category: 'body_kit',
    compatibleMakes: ['Porsche', 'BMW', 'Nissan', 'Supra'],
    costPriceUsd: 240,
    profitMargin: 0.2,
    sellingPriceUsd: 288,
    aiMatchNotes: 'High-strength dry carbon; top-rated supplier (4.9/5).',
  },
  {
    id: 'prod-2',
    sourcePlatform: 'aliexpress',
    titleEn: 'LED Ambient Starlight Headliner Kit (64 Colors)',
    titleAr: 'إضاءة سقف نجوم LED ذكية (64 لون)',
    category: 'interior',
    compatibleMakes: ['Universal'],
    costPriceUsd: 65,
    profitMargin: 0.2,
    sellingPriceUsd: 78,
    aiMatchNotes: 'Universal 12V fitment with mobile app sync.',
  },
];

storeRouter.get('/', (req, res) => {
  const country = (req.query.country as string) || 'JO';
  const make = (req.query.make as string) || '';

  const filtered = make
    ? productsMemory.filter((p) => p.compatibleMakes.includes(make) || p.compatibleMakes.includes('Universal'))
    : productsMemory;

  const localized = filtered.map((p) => ({
    ...p,
    localPrice: convertUsdToLocal(p.sellingPriceUsd, country),
  }));

  res.json({ products: localized });
});

storeRouter.post('/ai-import', async (req, res) => {
  try {
    const curated = await curateProductWithAI(req.body);
    const saved = { id: uuidv4(), ...curated };
    productsMemory.unshift(saved);
    res.status(201).json({ product: saved });
  } catch (err: any) {
    res.status(500).json({ error: err.message || 'AI curation failed' });
  }
});
