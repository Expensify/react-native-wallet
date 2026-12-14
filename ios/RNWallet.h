#import <Foundation/Foundation.h>
#import <React/RCTEventEmitter.h>

#ifdef RCT_NEW_ARCH_ENABLED
#if __has_include(<RNWalletSpec/RNWalletSpec.h>)
#import <RNWalletSpec/RNWalletSpec.h>
#else
#import "RNWalletSpec.h"
#endif
@interface RNWallet : RCTEventEmitter <NativeWalletSpec>

#else
#import <React/RCTBridgeModule.h>
@interface RNWallet : RCTEventEmitter <RCTBridgeModule>
#endif

@end
