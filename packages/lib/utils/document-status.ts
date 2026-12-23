import { DocumentStatus } from '@prisma/client';

/**
 * Single source of truth for which document statuses are finished, meaning
 * the document is no longer editable.
 *
 * Any status not listed here is treated as not finished.
 */
export const FINISHED_DOCUMENT_STATUSES: readonly DocumentStatus[] = [
  DocumentStatus.COMPLETED,
  DocumentStatus.REJECTED,
  DocumentStatus.CANCELLED,
];

export const isDocumentStatusFinished = (status: DocumentStatus) => FINISHED_DOCUMENT_STATUSES.includes(status);
