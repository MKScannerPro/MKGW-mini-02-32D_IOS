//
//  MKCSDeviceParamsListController.h
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2024/11/01.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <MKScannerCommonModule/MKScannerBleBaseController.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKCSDeviceParamsListController : MKScannerBleBaseController

@property (nonatomic, copy)NSString *deviceType;

@end

NS_ASSUME_NONNULL_END
