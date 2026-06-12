//
//  MKCSDataReportModel.h
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2024/11/01.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerDataReportProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKCSDataReportModel : NSObject<MKScannerDataReportProtocol>

@property (nonatomic, copy)NSString *timeout;

@end

NS_ASSUME_NONNULL_END
