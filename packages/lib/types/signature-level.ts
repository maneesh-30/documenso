import { z } from 'zod';

/**
 * The signature tier an envelope is signed at.
 *
 * - `SES` — Simple Electronic Signature.
 * - `AES` — Advanced Electronic Signature.
 * - `QES` — Qualified Electronic Signature.
 *
 * Stored as free-form TEXT on `Envelope.signatureLevel`, so validation lives here.
 */
export const ZSignatureLevelSchema = z.enum(['SES', 'AES', 'QES']);

export const SignatureLevel = ZSignatureLevelSchema.enum;

export type TSignatureLevel = z.infer<typeof ZSignatureLevelSchema>;

/**
 * Validate a raw `signatureLevel` value. Unknown or missing values are treated as `SES`.
 */
export const parseSignatureLevel = (value: unknown): TSignatureLevel => {
  const result = ZSignatureLevelSchema.safeParse(value);

  return result.success ? result.data : SignatureLevel.SES;
};
