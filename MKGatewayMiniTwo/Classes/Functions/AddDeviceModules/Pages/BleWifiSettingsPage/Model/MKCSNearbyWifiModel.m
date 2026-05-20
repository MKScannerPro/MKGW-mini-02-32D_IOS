//
//  MKCSNearbyWifiModel.m
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2026/5/20.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKCSNearbyWifiModel.h"

#import "MKCSCentralManager.h"
#import "MKCSInterface+MKCSConfig.h"

@interface MKCSNearbyWifiModel ()<mk_cs_centralManagerScanWifiDelegate>

@end

@implementation MKCSNearbyWifiModel

#pragma mark - mk_cs_centralManagerScanWifiDelegate
- (void)mk_cs_receiveWifi:(NSString *)content {
    if (self.receiveWifiBlock) {
        self.receiveWifiBlock(content);
    }
}

- (void)startWifiScanWithSucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSInterface cs_startWifiScanWithSucBlock:^{
        [MKCSCentralManager shared].wifiDelegate = self;
    } failedBlock:failedBlock];
}

@end
