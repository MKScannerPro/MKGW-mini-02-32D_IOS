//
//  MKCSPirSensorDataPageModel.m
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2026/3/5.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKCSPirSensorDataPageModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCSMQTTDataManager.h"
#import "MKCSMQTTInterface.h"

#import "MKCSManageBleDevicesManager.h"

@implementation MKCSPirSensorDataPageModel

- (void)dealloc {
    NSLog(@"MKCSPirSensorDataPageModel销毁");
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

#pragma mark - Notes
- (void)receiveSensorDatas:(NSNotification *)note {
    NSDictionary *user = note.userInfo;
    if (!ValidDict(user) || !ValidStr(user[@"device_info"][@"mac"]) || ![[MKScannerDeviceModelManager shared].macAddress isEqualToString:user[@"device_info"][@"mac"]]) {
        return;
    }
    NSDictionary *dataDic = user[@"data"];
    if (![dataDic[@"mac"] isEqualToString:[MKCSManageBleDevicesManager shared].bleMac]) {
        return;
    }
    NSString *doorState = ([dataDic[@"hall_status"] integerValue] == 1 ? @"Door open" : @"Door close");
    NSString *pirState = ([dataDic[@"pir_status"] integerValue] == 1 ? @"occupied" : @"not occupied");
    if (self.receiveSensorDataBlock) {
        self.receiveSensorDataBlock(doorState, pirState);
    }
}


#pragma mark - Public method
- (void)notifySensorData:(BOOL)isOn
                sucBlock:(void (^)(void))sucBlock
             failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_notifyMKPirSensorDataWithBleMac:[MKCSManageBleDevicesManager shared].bleMac
                                                   notify:isOn
                                               macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                    topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                 sucBlock:^(id  _Nonnull returnData) {
        if (isOn) {
            [[NSNotificationCenter defaultCenter] addObserver:self
                                                     selector:@selector(receiveSensorDatas:)
                                                         name:MKCSReceiveMKPirSensorDataNotification
                                                       object:nil];
        }else {
            [[NSNotificationCenter defaultCenter] removeObserver:self];
        }
        if (sucBlock) {
            sucBlock();
        }
    }
                                              failedBlock:failedBlock];
}

@end
