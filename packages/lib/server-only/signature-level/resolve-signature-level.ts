export const SIGNATURE_LEVEL = {
  SES: 'SES',
} as const;

export type TSignatureLevel = (typeof SIGNATURE_LEVEL)[keyof typeof SIGNATURE_LEVEL];

/**
 * Resolve the signature level a new envelope should be created with.
 *
 * Only simple electronic signatures (SES) are supported on this instance, so every
 * request resolves to SES. The level is always written explicitly instead of relying
 * on the database default.
 */
export const resolveSignatureLevel = (_options?: {
  requested?: string | null;
}): TSignatureLevel => {
  return SIGNATURE_LEVEL.SES;
};
