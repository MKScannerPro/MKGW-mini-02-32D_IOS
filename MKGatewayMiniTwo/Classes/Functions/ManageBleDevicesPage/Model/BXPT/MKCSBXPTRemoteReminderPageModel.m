//
//  MKCSBXPTRemoteReminderPageModel.m
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2026/3/5.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKCSBXPTRemoteReminderPageModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCSMQTTDataManager.h"
#import "MKCSMQTTInterface.h"

#import "MKCSManageBleDevicesManager.h"

@implementation MKCSBXPTRemoteReminderPageModel

- (instancetype)init {
    if (self = [super init]) {
        _supportBuzzer = NO;
    }
    return self;
}

- (void)ledRemoteReminderWithColor:(NSInteger)color
                      blinkingTime:(NSInteger)blinkingTime
                  blinkingInterval:(NSInteger)blinkingInterval
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_bxpBXPTLedRemoteReminderWithBleMac:[MKCSManageBleDevicesManager shared].bleMac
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

@end
