//
//  MKCSBXPSRemoteReminderModel.m
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2025/1/20.
//  Copyright © 2025 aadyx2007@163.com. All rights reserved.
//

#import "MKCSBXPSRemoteReminderModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCSMQTTDataManager.h"
#import "MKCSMQTTInterface.h"

#import "MKCSManageBleDevicesManager.h"

@implementation MKCSBXPSRemoteReminderModel

- (instancetype)init {
    if (self = [super init]) {
        _supportBuzzer = YES;
    }
    return self;
}

- (void)ledRemoteReminderWithColor:(NSInteger)color
                      blinkingTime:(NSInteger)blinkingTime
                  blinkingInterval:(NSInteger)blinkingInterval
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock; {
    [MKCSMQTTInterface cs_bxpBXPSLedRemoteReminderWithBleMac:[MKCSManageBleDevicesManager shared].bleMac
                                                       color:color
                                                blinkingTime:blinkingTime
                                            blinkingInterval:blinkingInterval
                                                  macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                       topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                    sucBlock:^(id  _Nonnull returnData) {
        if (sucBlock) {
            sucBlock();
        }
    }
                                                 failedBlock:failedBlock];
}

- (void)buzzerRemoteReminderWithRingingTime:(NSInteger)ringingTime
                            ringingInterval:(NSInteger)ringingInterval
                                   sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_bxpSBuzzerRemoteReminderWithBleMac:[MKCSManageBleDevicesManager shared].bleMac
                                                    ringTime:ringingTime
                                                ringInterval:ringingInterval
                                                  macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                       topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                    sucBlock:^(id  _Nonnull returnData) {
        if (sucBlock) {
            sucBlock();
        }
    }
                                                 failedBlock:failedBlock];
}

@end
