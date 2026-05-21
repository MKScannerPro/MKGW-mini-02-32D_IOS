//
//  MKCSResetByButtonModel.m
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2026/5/20.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKCSResetByButtonModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCSMQTTInterface.h"

@implementation MKCSResetByButtonModel

- (instancetype)init {
    if (self = [super init]) {
        _supportDisable = NO;
    }
    return self;
}

- (void)readDataWithSucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_readKeyResetTypeWithMacAddress:[MKScannerDeviceModelManager shared].macAddress topic:[MKScannerDeviceModelManager shared].subscribedTopic sucBlock:^(id  _Nonnull returnData) {
        self.type = [returnData[@"data"][@"key_reset_type"] integerValue];
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:failedBlock];
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_configKeyResetType:self.type macAddress:[MKScannerDeviceModelManager shared].macAddress topic:[MKScannerDeviceModelManager shared].subscribedTopic sucBlock:^(id  _Nonnull returnData) {
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:failedBlock];
}

@end
