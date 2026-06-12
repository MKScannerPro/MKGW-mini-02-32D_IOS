//
//  MKCSNetworkStatusModel.h
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2024/11/01.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerNetworkStatusProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKCSNetworkStatusModel : NSObject<MKScannerNetworkStatusProtocol>

@property (nonatomic, copy)NSString *interval;

@end

NS_ASSUME_NONNULL_END
