//
//  MKCSButtonPageV1Model.h
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2026/6/11.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerButtonV1Protocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKCSButtonPageV1Model : NSObject<MKScannerButtonV1Protocol>

@property (nonatomic, copy)NSString *title;

@property (nonatomic, strong)NSDictionary *deviceBleInfo;

/// 设备断开连接
@property (nonatomic, copy)void (^receiveDisconnectBlock)(void);

@end

NS_ASSUME_NONNULL_END
