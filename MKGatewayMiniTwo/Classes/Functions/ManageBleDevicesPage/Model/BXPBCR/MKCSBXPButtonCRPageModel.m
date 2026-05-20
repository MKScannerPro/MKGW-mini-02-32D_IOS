//
//  MKCSBXPButtonCRPageModel.m
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2026/3/4.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKCSBXPButtonCRPageModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCSMQTTDataManager.h"
#import "MKCSMQTTInterface.h"

#import "MKCSManageBleDevicesManager.h"

#import "MKCSButtonDFUV2Model.h"

#import "MKCSBXPButtonCRAccDataPageModel.h"
#import "MKCSBXPButtonCRAdvParamsModel.h"
#import "MKCSBXPButtonCRAlarmEventModel.h"
#import "MKCSBXPButtonCRRemoteReminderModel.h"


@implementation MKCSBXPButtonCRPageModel

- (void)dealloc {
    NSLog(@"MKCSBXPButtonCRPageModel销毁");
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (instancetype)init {
    if (self = [super init]) {
        _title = [MKScannerDeviceModelManager shared].deviceName;
        _deviceBleInfo = [MKCSManageBleDevicesManager shared].deviceBleInfo;
        [self addNotes];
    }
    return self;
}

- (id <MKScannerButtonDfuV2Protocol>)dfuProtocol {
    return [[MKCSButtonDFUV2Model alloc] init];
}

- (id <MKScannerRemoteReminderProtocol>)remoteReminderProtocol {
    return [[MKCSBXPButtonCRRemoteReminderModel alloc] init];
}

- (id <MKScannerAccDataProtocol>)accProtocol {
    return [[MKCSBXPButtonCRAccDataPageModel alloc] init];
}

- (id <MKScannerBXPButtonCRAlarmEventProtocol>)alarmEventProtocol {
    return [[MKCSBXPButtonCRAlarmEventModel alloc] init];
}

- (id <MKScannerBXPCAdvParamsProtocol>)advProtocol {
    return [[MKCSBXPButtonCRAdvParamsModel alloc] init];
}

- (void)clearEventCountWithType:(NSInteger)type
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_clearBXPButtonCREventCountWithType:type
                                               bleMacAddress:[MKCSManageBleDevicesManager shared].bleMac
                                                  macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                       topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                    sucBlock:^(id  _Nonnull returnData) {
        if (sucBlock) {
            sucBlock();
        }
    }
                                                 failedBlock:failedBlock];
}

- (void)readConnectedStatusWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_readBXPButtonCRConnectedStatusWithBleMacAddress:[MKCSManageBleDevicesManager shared].bleMac
                                                               macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                    topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                                 sucBlock:sucBlock
                                                              failedBlock:failedBlock];
}

- (void)dismissBXPButtonCRAlarmStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_dismissBXPButtonCRAlarmStatusWithBleMacAddress:[MKCSManageBleDevicesManager shared].bleMac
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
    [MKCSMQTTInterface cs_bxpBtnCRRemotePowerOffWithBleMac:[MKCSManageBleDevicesManager shared].bleMac
                                                macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                     topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                  sucBlock:sucBlock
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
