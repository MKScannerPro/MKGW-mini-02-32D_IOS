//
//  MKCSBXPSPageModel.m
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2026/3/4.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKCSBXPSPageModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCSMQTTDataManager.h"
#import "MKCSMQTTInterface.h"

#import "MKCSManageBleDevicesManager.h"

#import "MKCSButtonDFUV2Model.h"

#import "MKCSBXPSAccDataPageModel.h"
#import "MKCSBXPSAdvParamsModel.h"
#import "MKCSBXPSHallCountPageModel.h"
#import "MKCSBXPSHistoricalTHDataPageModel.h"
#import "MKCSBXPSRealTimeTHDataPageModel.h"
#import "MKCSBXPSRemoteReminderModel.h"
#import "MKCSBXPSTHDataSampleRateModel.h""


@implementation MKCSBXPSPageModel

- (void)dealloc {
    NSLog(@"MKCSBXPSPageModel销毁");
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (instancetype)init {
    if (self = [super init]) {
        _title = [MKScannerDeviceModelManager shared].deviceName;
        _deviceBleInfo = [MKCSManageBleDevicesManager shared].deviceBleInfo;
        _supportBatteryMode = YES;
        [self addNotes];
    }
    return self;
}

- (id <MKScannerButtonDfuV2Protocol>)dfuProtocol {
    return [[MKCSButtonDFUV2Model alloc] init];
}

- (id <MKScannerRealTimeTHDataProtocol>)realTimeTHDataProtocol {
    return [[MKCSBXPSRealTimeTHDataPageModel alloc] init];
}

- (id <MKScannerBXPSHistoricalTHDataProtocol>)historicalTHDataProtocol {
    return [[MKCSBXPSHistoricalTHDataPageModel alloc] init];
}

- (id <MKScannerAccDataProtocol>)accProtocol {
    return [[MKCSBXPSAccDataPageModel alloc] init];
}

- (id <MKScannerTHDataSampleRateProtocol>)sampleRateProtocol {
    return [[MKCSBXPSTHDataSampleRateModel alloc] init];
}

- (id <MKScannerBXPSHallCountProtocol>)hallCountProtocol {
    return [[MKCSBXPSHallCountPageModel alloc] init];
}

- (id <MKScannerBXPSReminderProtocol>)remoteReminderProtocol {
    return [[MKCSBXPSRemoteReminderModel alloc] init];
}

- (id <MKScannerBXPSAdvParamsProtocol>)advProtocol {
    return [[MKCSBXPSAdvParamsModel alloc] init];
}


- (void)readDeviceDatasWithSucBlock:(void (^)(MKScannerBXPSReadModel *readModel))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_readBXPSConnectedStatusWithBleMacAddress:[MKCSManageBleDevicesManager shared].bleMac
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
        MKScannerBXPSReadModel *tempModel = [[MKScannerBXPSReadModel alloc] init];
        if (returnData[@"data"][@"battery_level"]) {
            tempModel.batteryLevel = [NSString stringWithFormat:@"%@",returnData[@"data"][@"battery_level"]];
        }
        tempModel.batteryVoltage = [NSString stringWithFormat:@"%@",returnData[@"data"][@"battery_v"]];
        
        if (sucBlock) {
            sucBlock(tempModel);
        }
    }                                                  failedBlock:failedBlock];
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
    [MKCSMQTTInterface cs_bxpBXPSPowerOffWithBleMac:[MKCSManageBleDevicesManager shared].bleMac
                                         macAddress:[MKScannerDeviceModelManager shared].macAddress
                                              topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                           sucBlock:sucBlock
                                        failedBlock:failedBlock];
}

- (void)readBatteryAdvModeWithSucBlock:(void (^)(NSInteger mode))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_readBXPSBatteryAdvModeWithBleMac:[MKCSManageBleDevicesManager shared].bleMac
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
    [MKCSMQTTInterface cs_configBXPSBatteryAdvMode:mode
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

- (void)addNotes {
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(receiveDisconnect:)
                                                 name:MKCSReceiveGatewayDisconnectBXPButtonNotification
                                               object:nil];
}

@end
