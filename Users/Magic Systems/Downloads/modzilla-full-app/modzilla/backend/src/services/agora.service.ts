import { RtcTokenBuilder, RtcRole } from 'agora-access-token';
import { config } from '../config/env';

export function generateLiveToken(channelName: string, uid: number, isHost: boolean): string {
  if (!config.agoraAppId || !config.agoraAppCertificate) {
    return `dev-token-${channelName}-${uid}`;
  }
  const role = isHost ? RtcRole.PUBLISHER : RtcRole.SUBSCRIBER;
  const expirationTimeInSeconds = 3600;
  const currentTimestamp = Math.floor(Date.now() / 1000);
  const privilegeExpiredTs = currentTimestamp + expirationTimeInSeconds;

  return RtcTokenBuilder.buildTokenWithUid(
    config.agoraAppId,
    config.agoraAppCertificate,
    channelName,
    uid,
    role,
    privilegeExpiredTs
  );
}
