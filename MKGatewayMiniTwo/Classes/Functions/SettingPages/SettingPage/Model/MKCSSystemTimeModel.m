//
//  MKCSSystemTimeModel.m
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2026/5/20.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKCSSystemTimeModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCSMQTTInterface.h"

#import "MKCSNTPServerModel.h"

@implementation MKCSSystemTimeModel

- (id <MKScannerNTPServerProtocol>)ntpServerProtocol {
    return [[MKCSNTPServerModel alloc] init];
}

- (void)readUTCTimeDataWithSucBlock:(void (^)(NSDictionary *dic))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_readDeviceUTCTimeWithMacAddress:[MKScannerDeviceModelManager shared].macAddress
                                                    topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                 sucBlock:sucBlock
                                              failedBlock:failedBlock];
}

- (void)configTimezone:(NSInteger)timeZone
             timestamp:(NSTimeInterval)timestamp
              sucBlock:(void (^)(void))sucBlock
           failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_configDeviceTimeZone:timeZone
                                     timestamp:timestamp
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
