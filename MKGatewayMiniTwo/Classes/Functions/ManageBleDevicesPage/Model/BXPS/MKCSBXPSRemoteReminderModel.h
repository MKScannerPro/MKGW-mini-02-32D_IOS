//
//  MKCSBXPSRemoteReminderModel.h
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2025/1/20.
//  Copyright © 2025 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerBXPSReminderProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKCSBXPSRemoteReminderModel : NSObject<MKScannerBXPSReminderProtocol>

/// 是否支持蜂鸣器功能
@property (nonatomic, assign)BOOL supportBuzzer;

@end

NS_ASSUME_NONNULL_END
