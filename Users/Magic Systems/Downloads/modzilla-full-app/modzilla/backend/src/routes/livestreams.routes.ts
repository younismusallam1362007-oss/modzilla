import { Router } from 'express';
import { v4 as uuidv4 } from 'uuid';
import { generateLiveToken } from '../services/agora.service';
import { calculateGiftSplit } from '../services/gift.service';
import { convertUsdToLocal } from '../services/localization.service';

export const livestreamsRouter = Router();

const activeStreams = [
  {
    id: 'stream-1',
    hostName: 'Tariq_GT3',
    carName: 'Porsche 911 GT3 RS (Custom Carbon)',
    title: 'Live Track Prep & Dyno Run!',
    agoraChannel: 'modzilla_gt3_live',
    viewerCount: 1420,
    totalGiftsUsd: 420.5,
  },
];

const giftsCatalog = [
  { id: 'turbo_boost', nameEn: 'Turbo Boost', nameAr: 'توربو بوست', coins: 50, usdValue: 0.99 },
  { id: 'nitro_flame', nameEn: 'Nitro Flame', nameAr: 'لهب النيترو', coins: 250, usdValue: 4.99 },
  { id: 'gold_rims', nameEn: 'Gold Rims', nameAr: 'جنوط ذهبية', coins: 1000, usdValue: 19.99 },
  { id: 'supercar_trophy', nameEn: 'Modzilla Trophy', nameAr: 'كأس مودزيلا', coins: 5000, usdValue: 99.99 },
];

livestreamsRouter.get('/', (_req, res) => {
  res.json({ streams: activeStreams, giftsCatalog });
});

livestreamsRouter.post('/start', (req, res) => {
  const channel = `modzilla_${uuidv4().slice(0, 8)}`;
  const token = generateLiveToken(channel, 1, true);
  const stream = {
    id: uuidv4(),
    hostName: req.body.hostName || 'Driver',
    carName: req.body.carName || 'Custom Build',
    title: req.body.title || 'Live Car Show',
    agoraChannel: channel,
    viewerCount: 1,
    totalGiftsUsd: 0,
  };
  activeStreams.unshift(stream);
  res.status(201).json({ stream, token });
});

livestreamsRouter.post('/:id/gift', (req, res) => {
  const { giftId, country } = req.body;
  const gift = giftsCatalog.find((g) => g.id === giftId);
  if (!gift) return res.status(404).json({ error: 'Gift not found' });

  const split = calculateGiftSplit(gift.usdValue);
  const stream = activeStreams.find((s) => s.id === req.params.id);
  if (stream) {
    stream.totalGiftsUsd = Number((stream.totalGiftsUsd + split.grossUsd).toFixed(2));
  }

  res.json({
    gift,
    split,
    localDisplay: convertUsdToLocal(split.grossUsd, country),
  });
});
