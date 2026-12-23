import { prisma } from '@documenso/prisma';

import { AppError, AppErrorCode } from '../../errors/app-error';

/**
 * Load a subscription claim from the database.
 *
 * Throws if the claim does not exist.
 */
export const getSubscriptionClaim = async (claimId: string) => {
  const subscriptionClaim = await prisma.subscriptionClaim.findFirst({
    where: {
      id: claimId,
    },
  });

  if (!subscriptionClaim) {
    throw new AppError(AppErrorCode.NOT_FOUND, {
      message: `Subscription claim ${claimId} not found`,
    });
  }

  return subscriptionClaim;
};
