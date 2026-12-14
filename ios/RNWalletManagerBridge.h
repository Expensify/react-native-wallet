#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

// Mirrors OperationResult in AddPassResponse.swift, which Objective-C++ cannot import under Swift Package Manager.
typedef NS_ENUM(NSInteger, RNWalletOperationResult) {
  RNWalletOperationResultDeclined = -1,
  RNWalletOperationResultCompleted = 0,
  RNWalletOperationResultCanceled = 1,
  RNWalletOperationResultRetry = 2,
  RNWalletOperationResultError = 3,
};

typedef void (^RNWalletCompletion)(RNWalletOperationResult result, NSDictionary *_Nullable data);

@protocol RNWalletManagerBridgeDelegate <NSObject>
- (void)sendEventWithName:(NSString *)name result:(NSDictionary *)result;
@end

// Swift Package Manager does not expose the Swift header to Objective-C++, so RNWallet.mm calls WalletManager through this class.
// A new WalletManager method used by RNWallet.mm needs a wrapper here and in RNWalletManagerBridge.m.
@interface RNWalletManagerBridge : NSObject

@property (nonatomic, weak, nullable) id<RNWalletManagerBridgeDelegate> delegate;
@property (nonatomic, readonly) NSString *packageName;

+ (NSArray<NSString *> *)supportedEvents;

- (BOOL)checkWalletAvailability;
- (void)IOSPresentAddPaymentPassViewWithCardData:(NSDictionary *)cardData completion:(RNWalletCompletion)completion;
- (void)IOSHandleAddPaymentPassResponseWithPayload:(NSDictionary *)payload completion:(RNWalletCompletion)completion;
- (void)IOSFailAddPaymentPass;
- (NSNumber *)getCardStatusBySuffixWithLast4Digits:(NSString *)last4Digits;
- (NSNumber *)getCardStatusByIdentifierWithIdentifier:(NSString *)identifier;
- (NSArray<NSDictionary *> *)listAppleWalletPasses;
- (void)activateAppleWalletPassWithPassData:(NSDictionary *)passData completion:(RNWalletCompletion)completion;
- (BOOL)presentAppleWalletPassWithLastDigits:(NSString *)lastDigits;
- (BOOL)canAddCardToAppleWalletWithPrimaryAccountIdentifier:(NSString *)primaryAccountIdentifier lastDigits:(NSString *)lastDigits;

@end

NS_ASSUME_NONNULL_END
