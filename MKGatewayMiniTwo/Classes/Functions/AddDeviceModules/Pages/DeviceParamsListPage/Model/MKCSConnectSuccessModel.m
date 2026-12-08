//
//  MKCSConnectSuccessModel.m
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2026/12/8.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKCSConnectSuccessModel.h"

#import "MKMacroDefines.h"

#import "MKCSDeviceModel.h"

#import "MKScannerDeviceDatabaseManager.h"

@implementation MKCSConnectSuccessModel

#pragma mark - MKScannerConnectSuccessProtocol
- (NSString *)deviceName {
    return SafeStr(self.deviceModel.deviceName);
}

- (void)setDeviceName:(NSString *)deviceName {
    self.deviceModel.deviceName = SafeStr(deviceName);
}

- (void)saveDeviceWithSucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    [MKScannerDeviceDatabaseManager insertDeviceList:@[self.deviceModel]
                                          config:[MKCSDeviceModel dbConfig]
                                        sucBlock:sucBlock
                                     failedBlock:failedBlock];
}

- (NSString *)backViewControllerClassName {
    return @"MKCSDeviceListController";
}

- (NSString *)addDeviceSuccessNotificationName {
    return @"mk_cs_addNewDeviceSuccessNotification";
}

- (id)deviceModelForNotification {
    MKCSDeviceModel *deviceModel = [[MKCSDeviceModel alloc] init];
    deviceModel.deviceType = self.deviceModel.deviceType;
    deviceModel.clientID = self.deviceModel.clientID;
    deviceModel.deviceName = self.deviceModel.deviceName;
    deviceModel.subscribedTopic = self.deviceModel.subscribedTopic;
    deviceModel.publishedTopic = self.deviceModel.publishedTopic;
    deviceModel.macAddress = self.deviceModel.macAddress;
    deviceModel.lwtStatus = self.deviceModel.lwtStatus;
    deviceModel.lwtTopic = self.deviceModel.lwtTopic;
    deviceModel.onLineState = MKScannerDeviceModelStateOnline;
    return deviceModel;
}

@end
