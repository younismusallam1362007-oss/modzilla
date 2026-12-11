import { GoogleGenAI } from '@google/genai';
import { config } from '../config/env';

export interface ImportedProductDraft {
  sourcePlatform: 'alibaba' | 'aliexpress' | 'amazon';
  sourceUrl: string;
  titleEn: string;
  titleAr: string;
  descriptionEn: string;
  descriptionAr: string;
  category: 'body_kit' | 'interior' | 'lighting' | 'performance' | 'spare_parts';
  compatibleMakes: string[];
  costPriceUsd: number;
  profitMargin: number;
  sellingPriceUsd: number;
  aiMatchNotes: string;
}

export async function curateProductWithAI(params: {
  sourcePlatform: 'alibaba' | 'aliexpress' | 'amazon';
  sourceUrl: string;
  rawTitle: string;
  costPriceUsd: number;
  customMargin?: number;
}): Promise<ImportedProductDraft> {
  const margin = params.customMargin ?? config.storeDefaultProfitMargin;
  const sellingPriceUsd = Number((params.costPriceUsd * (1 + margin)).toFixed(2));

  if (!config.geminiApiKey) {
    return {
      sourcePlatform: params.sourcePlatform,
      sourceUrl: params.sourceUrl,
      titleEn: params.rawTitle,
      titleAr: `قطعة تعديل: ${params.rawTitle}`,
      descriptionEn: `AI-curated car modification part imported from ${params.sourcePlatform}.`,
      descriptionAr: `قطعة تعديل وزينة منتقاة بالذكاء الاصطناعي من ${params.sourcePlatform}.`,
      category: 'body_kit',
      compatibleMakes: ['Universal', 'BMW', 'Porsche', 'Nissan', 'Toyota'],
      costPriceUsd: params.costPriceUsd,
      profitMargin: margin,
      sellingPriceUsd,
      aiMatchNotes: 'Auto-curated in dev mode (configure GEMINI_API_KEY for live NLP enrichment).',
    };
  }

  const ai = new GoogleGenAI({ apiKey: config.geminiApiKey });
  const prompt = `You are MODZILLA's automotive AI merchandiser.
Given this supplier product:
Platform: ${params.sourcePlatform}
Raw Title: ${params.rawTitle}
Cost USD: ${params.costPriceUsd}

Return strictly valid JSON with keys:
titleEn, titleAr, descriptionEn, descriptionAr, category (one of: body_kit, interior, lighting, performance, spare_parts), compatibleMakes (array of car brands), aiMatchNotes.`;

  const response = await ai.models.generateContent({
    model: 'gemini-2.5-flash',
    contents: prompt,
  });

  const text = response.text?.replace(/```json|```/g, '').trim() || '{}';
  const parsed = JSON.parse(text);

  return {
    sourcePlatform: params.sourcePlatform,
    sourceUrl: params.sourceUrl,
    titleEn: parsed.titleEn || params.rawTitle,
    titleAr: parsed.titleAr || params.rawTitle,
    descriptionEn: parsed.descriptionEn || '',
    descriptionAr: parsed.descriptionAr || '',
    category: parsed.category || 'body_kit',
    compatibleMakes: Array.isArray(parsed.compatibleMakes) ? parsed.compatibleMakes : ['Universal'],
    costPriceUsd: params.costPriceUsd,
    profitMargin: margin,
    sellingPriceUsd,
    aiMatchNotes: parsed.aiMatchNotes || 'Verified by MODZILLA AI',
  };
}
