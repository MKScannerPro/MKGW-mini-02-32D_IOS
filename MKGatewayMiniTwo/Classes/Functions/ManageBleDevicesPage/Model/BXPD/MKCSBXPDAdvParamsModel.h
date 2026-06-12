//
//  MKCSBXPDAdvParamsModel.h
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2025/1/21.
//  Copyright © 2025 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerBXPDAdvParamsProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKCSBXPDAdvParamsModel : NSObject<MKScannerBXPDAdvParamsProtocol>

@property (nonatomic, assign)NSInteger multiples;

@end

NS_ASSUME_NONNULL_END
