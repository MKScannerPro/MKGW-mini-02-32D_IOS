//
//  MKCSDeviceModel.h
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2024/11/01.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKScannerDeviceModel.h"

@class MKScannerDeviceDBConfig;

NS_ASSUME_NONNULL_BEGIN

@interface MKCSDeviceModel : MKScannerDeviceModel

/**
 当前model的订阅主题，当用户设置了app的订阅主题时，返回设置的订阅主题，否则返回当前model的订阅主题
 
 @return subscribedTopic
 */
- (NSString *)currentSubscribedTopic;

/**
 当前model的发布主题，当用户设置了app的发布主题时，返回设置的发布主题，否则返回当前model的发布主题
 
 @return publishedTopic
 */
- (NSString *)currentPublishedTopic;

/**
 数据库配置
 */
+ (MKScannerDeviceDBConfig *)dbConfig;

@end

NS_ASSUME_NONNULL_END
