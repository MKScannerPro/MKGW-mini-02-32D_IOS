//
//  MKCSBXPCTHDataSampleRateModel.m
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2025/2/8.
//  Copyright © 2025 aadyx2007@163.com. All rights reserved.
//

#import "MKCSBXPCTHDataSampleRateModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCSMQTTDataManager.h"
#import "MKCSMQTTInterface.h"

#import "MKCSManageBleDevicesManager.h"

@implementation MKCSBXPCTHDataSampleRateModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_readBXPCTHDataSampleRateWithBleMacAddress:[MKCSManageBleDevicesManager shared].bleMac
                                                         macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                              topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                           sucBlock:^(id  _Nonnull returnData) {
        self.sampleRate = [NSString stringWithFormat:@"%@",returnData[@"data"][@"sampling_rate"]];
        if (sucBlock) {
            sucBlock();
        }
    }
                                                        failedBlock:failedBlock];
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_configBXPCSampleRate:[self.sampleRate integerValue]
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

@end
