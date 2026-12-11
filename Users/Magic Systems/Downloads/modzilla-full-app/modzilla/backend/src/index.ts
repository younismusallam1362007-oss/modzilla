import express from 'express';
import cors from 'cors';
import { config } from './config/env';
import { eventsRouter } from './routes/events.routes';
import { livestreamsRouter } from './routes/livestreams.routes';
import { storeRouter } from './routes/store.routes';

const app = express();
app.use(cors());
app.use(express.json());

app.get('/health', (_req, res) => {
  res.json({
    app: 'MODZILLA API',
    status: 'ok',
    commissionRate: config.liveGiftCommissionRate,
    storeMargin: config.storeDefaultProfitMargin,
  });
});

app.use('/api/events', eventsRouter);
app.use('/api/livestreams', livestreamsRouter);
app.use('/api/store', storeRouter);

app.listen(config.port, () => {
  console.log(`MODZILLA Backend running on port ${config.port}`);
});
