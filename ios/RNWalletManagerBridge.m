#import "RNWalletManagerBridge.h"

#if SWIFT_PACKAGE
@import react_native_wallet;
#elif __has_include(<react_native_wallet/react_native_wallet-Swift.h>)
#import <react_native_wallet/react_native_wallet-Swift.h>
#else
#import <react_native_wallet-Swift.h>
#endif

// No default case, so -Wswitch flags a new OperationResult case that is missing here.
static RNWalletOperationResult RNWalletOperationResultFromSwift(OperationResult result) {
  switch (result) {
    case OperationResultDeclined:
      return RNWalletOperationResultDeclined;
    case OperationResultCompleted:
      return RNWalletOperationResultCompleted;
    case OperationResultCanceled:
      return RNWalletOperationResultCanceled;
    case OperationResultRetry:
      return RNWalletOperationResultRetry;
    case OperationResultError:
      return RNWalletOperationResultError;
  }
  return RNWalletOperationResultError;
}

@interface RNWalletManagerBridge () <WalletDelegate>
@end

@implementation RNWalletManagerBridge {
  WalletManager *walletManager;
}

- (instancetype)init {
  self = [super init];
  if (self) {
    walletManager = [WalletManager new];
    walletManager.delegate = self;
  }
  return self;
}

+ (NSArray<NSString *> *)supportedEvents {
  return [WalletManager supportedEvents];
}

- (NSString *)packageName {
  return walletManager.packageName;
}

- (BOOL)checkWalletAvailability {
  return [walletManager checkWalletAvailability];
}

- (void)IOSPresentAddPaymentPassViewWithCardData:(NSDictionary *)cardData completion:(RNWalletCompletion)completion {
  [walletManager IOSPresentAddPaymentPassViewWithCardData:cardData completion:^(OperationResult result, NSDictionary *data) {
    completion(RNWalletOperationResultFromSwift(result), data);
  }];
}

- (void)IOSHandleAddPaymentPassResponseWithPayload:(NSDictionary *)payload completion:(RNWalletCompletion)completion {
  [walletManager IOSHandleAddPaymentPassResponseWithPayload:payload completion:^(OperationResult result, NSDictionary *data) {
    completion(RNWalletOperationResultFromSwift(result), data);
  }];
}

- (void)IOSFailAddPaymentPass {
  [walletManager IOSFailAddPaymentPass];
}

- (NSNumber *)getCardStatusBySuffixWithLast4Digits:(NSString *)last4Digits {
  return [walletManager getCardStatusBySuffixWithLast4Digits:last4Digits];
}

- (NSNumber *)getCardStatusByIdentifierWithIdentifier:(NSString *)identifier {
  return [walletManager getCardStatusByIdentifierWithIdentifier:identifier];
}

- (NSArray<NSDictionary *> *)listAppleWalletPasses {
  return [walletManager listAppleWalletPasses];
}

- (void)activateAppleWalletPassWithPassData:(NSDictionary *)passData completion:(RNWalletCompletion)completion {
  [walletManager activateAppleWalletPassWithPassData:passData completion:^(OperationResult result, NSDictionary *data) {
    completion(RNWalletOperationResultFromSwift(result), data);
  }];
}

- (BOOL)presentAppleWalletPassWithLastDigits:(NSString *)lastDigits {
  return [walletManager presentAppleWalletPassWithLastDigits:lastDigits];
}

- (BOOL)canAddCardToAppleWalletWithPrimaryAccountIdentifier:(NSString *)primaryAccountIdentifier lastDigits:(NSString *)lastDigits {
  return [walletManager canAddCardToAppleWalletWithPrimaryAccountIdentifier:primaryAccountIdentifier lastDigits:lastDigits];
}

- (void)sendEventWithName:(NSString *)name result:(NSDictionary *)result {
  [self.delegate sendEventWithName:name result:result];
}

@end
