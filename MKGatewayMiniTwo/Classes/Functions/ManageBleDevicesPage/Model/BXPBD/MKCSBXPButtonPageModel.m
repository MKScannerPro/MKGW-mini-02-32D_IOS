//
//  MKCSBXPButtonPageModel.m
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2026/3/4.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKCSBXPButtonPageModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCSMQTTDataManager.h"
#import "MKCSMQTTInterface.h"

#import "MKCSManageBleDevicesManager.h"

#import "MKCSButtonDFUV2Model.h"

#import "MKCSBXPButtonAccDataPageModel.h"
#import "MKCSBXPButtonAdvParamsModel.h"
#import "MKCSBXPButtonRemoteReminderModel.h"

@implementation MKCSBXPButtonPageModel

- (void)dealloc {
    NSLog(@"MKCSBXPButtonPageModel销毁");
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (instancetype)init {
    if (self = [super init]) {
        [self setupParams];
        [self addNotes];
    }
    return self;
}

- (id <MKScannerButtonDfuV2Protocol>)dfuProtocol2 {
    return [[MKCSButtonDFUV2Model alloc] init];
}

- (id <MKScannerRemoteReminderProtocol>)remoteReminderProtocol {
    return [[MKCSBXPButtonRemoteReminderModel alloc] init];
}

- (id <MKScannerAccDataProtocol>)accProtocol {
    return [[MKCSBXPButtonAccDataPageModel alloc] init];
}

- (id <MKScannerBXPCAdvParamsProtocol>)advProtocol {
    return [[MKCSBXPButtonAdvParamsModel alloc] init];
}

- (void)clearTriggerEventCountWithType:(NSInteger)type
                              sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_clearTriggerEventCount:type
                                          bleMac:[MKCSManageBleDevicesManager shared].bleMac
                                      macAddress:[MKScannerDeviceModelManager shared].macAddress
                                           topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                        sucBlock:^(id  _Nonnull returnData) {
        if (sucBlock) {
            sucBlock();
        }
    }
                                     failedBlock:failedBlock];
}

- (void)readDeviceDatasWithSucBlock:(void (^)(MKScannerBXPButtonReadModel *readModel))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_readBXPButtonConnectedStatusWithBleMacAddress:[MKCSManageBleDevicesManager shared].bleMac
                                                             macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                  topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                               sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            NSError *error = [[NSError alloc] initWithDomain:@"BXPButton"
                                                        code:-999
                                                    userInfo:@{@"errorInfo":@"Read Failed"}];
            if (failedBlock) {
                failedBlock(error);
            }
            return;
        }
        MKScannerBXPButtonReadModel *tempModel = [[MKScannerBXPButtonReadModel alloc] init];
        if (returnData[@"data"][@"battery_level"]) {
            tempModel.batteryLevel = [NSString stringWithFormat:@"%@",returnData[@"data"][@"battery_level"]];
        }
        tempModel.batteryVoltage = [NSString stringWithFormat:@"%@",returnData[@"data"][@"battery_v"]];
        tempModel.singleAlarmNum = [NSString stringWithFormat:@"%@",returnData[@"data"][@"single_alarm_num"]];
        tempModel.doubleAlarmNum = [NSString stringWithFormat:@"%@",returnData[@"data"][@"double_alarm_num"]];
        tempModel.longAlarmNum = [NSString stringWithFormat:@"%@",returnData[@"data"][@"long_alarm_num"]];
        tempModel.alarmStatus = [NSString stringWithFormat:@"%@",returnData[@"data"][@"alarm_status"]];
        if (sucBlock) {
            sucBlock(tempModel);
        }
    }
                                                            failedBlock:failedBlock];
}

- (void)dismissBXPButtonAlarmStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_dismissBXPButtonAlarmStatusWithBleMacAddress:[MKCSManageBleDevicesManager shared].bleMac
                                                            macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                 topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                              sucBlock:sucBlock
                                                           failedBlock:failedBlock];
}

- (void)disconnectWithSucBlock:(void (^)(id returnData))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_disconnectNormalBleDeviceWithBleMac:[MKCSManageBleDevicesManager shared].bleMac
                                                   macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                        topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                     sucBlock:sucBlock
                                                  failedBlock:failedBlock];
}

- (void)powerOffWithSucBlock:(void (^)(id returnData))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_bxpBtnRemotePowerOffWithBleMac:[MKCSManageBleDevicesManager shared].bleMac
                                              macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                   topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                sucBlock:sucBlock
                                             failedBlock:failedBlock];
}

- (void)readBatteryAdvModeWithSucBlock:(void (^)(NSInteger mode))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_bxpBtnReadBatteryAdvModeWithBleMac:[MKCSManageBleDevicesManager shared].bleMac
                                                  macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                       topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                    sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            NSError *error = [[NSError alloc] initWithDomain:@"BXPButton"
                                                        code:-999
                                                    userInfo:@{@"errorInfo":@"Read Failed"}];
            if (failedBlock) {
                failedBlock(error);
            }
            return;
        }
        NSInteger battMode = [returnData[@"data"][@"batt_adv_mode"] integerValue];
        if (sucBlock) {
            sucBlock(battMode);
        }
    }
                                                 failedBlock:failedBlock];
}

- (void)configBatteryAdvMode:(NSInteger)mode
                    sucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_bxpBtnConfigBatteryAdvMode:mode
                                              bleMac:[MKCSManageBleDevicesManager shared].bleMac
                                          macAddress:[MKScannerDeviceModelManager shared].macAddress
                                               topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                            sucBlock:^(id  _Nonnull returnData) {
        if (sucBlock) {
            sucBlock();
        }
    }
                                         failedBlock:failedBlock];
}

#pragma mark - notes
- (void)receiveDisconnect:(NSNotification *)note {
    NSDictionary *user = note.userInfo;
    if (!ValidDict(user) || !ValidStr(user[@"device_info"][@"mac"]) || ![[MKScannerDeviceModelManager shared].macAddress isEqualToString:user[@"device_info"][@"mac"]]) {
        return;
    }
    NSDictionary *dataDic = user[@"data"];
    if (![dataDic[@"mac"] isEqualToString:self.deviceBleInfo[@"data"][@"mac"]]) {
        return;
    }
    if (self.receiveDisconnectBlock) {
        self.receiveDisconnectBlock();
    }
}

#pragma mark - Private method
- (void)setupParams {
    _title = [MKScannerDeviceModelManager shared].deviceName;
    _deviceBleInfo = [MKCSManageBleDevicesManager shared].deviceBleInfo;
    
    NSString *firmware = _deviceBleInfo[@"data"][@"firmware_version"];
    firmware = [firmware stringByReplacingOccurrencesOfString:@"V" withString:@""];
    firmware = [firmware stringByReplacingOccurrencesOfString:@"." withString:@""];
    BOOL deviceV2 = ([firmware integerValue] >= 200);
    _supportBatteryMode = ([MKScannerDeviceModelManager shared].isV2 && deviceV2);
}

- (void)addNotes {
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(receiveDisconnect:)
                                                 name:MKCSReceiveGatewayDisconnectBXPButtonNotification
                                               object:nil];
}

@end
