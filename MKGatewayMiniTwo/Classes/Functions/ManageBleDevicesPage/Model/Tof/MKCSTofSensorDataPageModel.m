//
//  MKCSTofSensorDataPageModel.m
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2026/3/5.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKCSTofSensorDataPageModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCSMQTTDataManager.h"
#import "MKCSMQTTInterface.h"

#import "MKCSManageBleDevicesManager.h"

@implementation MKCSTofSensorDataPageModel

- (void)dealloc {
    NSLog(@"MKCSTofSensorDataPageModel销毁");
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
    NSString *distance = [NSString stringWithFormat:@"%@",dataDic[@"distance"]];
    if (self.receiveSensorDataBlock) {
        self.receiveSensorDataBlock(distance);
    }
}


#pragma mark - Public method
- (void)notifySensorData:(BOOL)isOn
                sucBlock:(void (^)(void))sucBlock
             failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_bxpMKTofNotifySensorDataWithBleMac:[MKCSManageBleDevicesManager shared].bleMac
                                                      notify:isOn
                                                  macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                       topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                    sucBlock:^(id  _Nonnull returnData) {
        if (isOn) {
            [[NSNotificationCenter defaultCenter] addObserver:self
                                                     selector:@selector(receiveSensorDatas:)
                                                         name:MKCSReceiveMKTofDistanceDataNotification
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
