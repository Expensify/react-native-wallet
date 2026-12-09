import Foundation
import React

@objc(RNAddToWalletButtonManager)
public class RNAddToWalletButtonManager: RCTViewManager {
  public override func view() -> UIView! {
    return RNAddToWalletButtonView()
  }

  public override static func requiresMainQueueSetup() -> Bool {
    return true
  }
}
