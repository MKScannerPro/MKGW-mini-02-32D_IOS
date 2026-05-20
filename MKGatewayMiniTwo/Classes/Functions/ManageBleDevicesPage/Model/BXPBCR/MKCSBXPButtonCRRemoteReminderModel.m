//
//  MKCSBXPButtonCRRemoteReminderModel.m
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2025/1/20.
//  Copyright © 2025 aadyx2007@163.com. All rights reserved.
//

#import "MKCSBXPButtonCRRemoteReminderModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCSMQTTInterface.h"

#import "MKCSManageBleDevicesManager.h"

@implementation MKCSBXPButtonCRRemoteReminderModel

- (instancetype)init {
    if (self = [super init]) {
        _supportVibarate = YES;
    }
    return self;
}

- (void)ledRemoteReminderWithBlinkingTime:(NSInteger)blinkingTime
                         blinkingInterval:(NSInteger)blinkingInterval
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_bxpBtnCRLedRemoteReminderWithBleMac:[MKCSManageBleDevicesManager shared].bleMac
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
    [MKCSMQTTInterface cs_bxpBtnCRBuzzerRemoteReminderWithBleMac:[MKCSManageBleDevicesManager shared].bleMac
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

- (void)vibrateRemoteReminderWithVibratingTime:(NSInteger)vibratingTime
                             vibrationInterval:(NSInteger)vibrationInterval
                                      sucBlock:(void (^)(void))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_bxpBtnCRVibratingRemoteReminderWithBleMac:[MKCSManageBleDevicesManager shared].bleMac
                                                      vibratingTime:vibratingTime
                                                  vibratingInterval:vibrationInterval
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
