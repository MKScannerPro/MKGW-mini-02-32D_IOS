//
//  MKCSDeviceModel.m
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2024/11/01.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKCSDeviceModel.h"

#import "MKScannerDeviceDBConfig.h"

#import "MKMacroDefines.h"

#import "MKCSMQTTDataManager.h"

@implementation MKCSDeviceModel

- (void)dealloc{
    NSLog(@"MKCSDeviceModel销毁");
}

#pragma mark - public method

- (NSString *)currentSubscribedTopic {
    if (ValidStr([MKCSMQTTDataManager shared].serverParams.publishTopic)) {
        return [MKCSMQTTDataManager shared].serverParams.publishTopic;
    }
    return self.subscribedTopic;
}

- (NSString *)currentPublishedTopic {
    if (ValidStr([MKCSMQTTDataManager shared].serverParams.subscribeTopic)) {
        return [MKCSMQTTDataManager shared].serverParams.subscribeTopic;
    }
    return self.publishedTopic;
}

+ (MKScannerDeviceDBConfig *)dbConfig {
    static MKScannerDeviceDBConfig *config = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        config = [MKScannerDeviceDBConfig configWithDBName:@"CSDeviceDB"
                                                tableName:@"CSDeviceTable"
                                              deviceClass:[MKCSDeviceModel class]
                                             extraColumns:@[@"lwtStatus", @"lwtTopic"]];
    });
    return config;
}

@end
