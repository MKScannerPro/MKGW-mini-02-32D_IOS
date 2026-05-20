//
//  MKCSNearbyWifiModel.h
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2026/5/20.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerBleNearbyWifiProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKCSNearbyWifiModel : NSObject<MKScannerBleNearbyWifiProtocol>

@property (nonatomic, copy)void (^receiveWifiBlock)(NSString *content);

- (void)startWifiScanWithSucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
