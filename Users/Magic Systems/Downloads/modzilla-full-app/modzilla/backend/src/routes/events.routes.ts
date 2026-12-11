import { Router } from 'express';
import { v4 as uuidv4 } from 'uuid';
import { convertUsdToLocal } from '../services/localization.service';

export const eventsRouter = Router();

const eventsMemory = [
  {
    id: 'evt-1',
    title: 'Amman Night Roll & Exotic Meet',
    eventType: 'car_meet',
    countryCode: 'JO',
    city: 'Amman',
    isOnline: false,
    entryFeeUsd: 15,
    prizePoolUsd: 1500,
    startsAt: '2026-12-18T19:00:00Z',
    status: 'upcoming',
  },
  {
    id: 'evt-2',
    title: 'Global Exhaust Sound Battle (Live)',
    eventType: 'online_showdown',
    countryCode: 'GLOBAL',
    city: 'Online',
    isOnline: true,
    entryFeeUsd: 5,
    prizePoolUsd: 3000,
    startsAt: '2026-12-20T20:00:00Z',
    status: 'upcoming',
  },
];

eventsRouter.get('/', (req, res) => {
  const country = (req.query.country as string) || 'JO';
  const localized = eventsMemory.map((e) => ({
    ...e,
    entryFeeLocal: convertUsdToLocal(e.entryFeeUsd, country),
    prizePoolLocal: convertUsdToLocal(e.prizePoolUsd, country),
  }));
  res.json({ events: localized });
});

eventsRouter.post('/', (req, res) => {
  const newEvent = {
    id: uuidv4(),
    ...req.body,
    status: 'upcoming',
  };
  eventsMemory.unshift(newEvent);
  res.status(201).json({ event: newEvent });
});
