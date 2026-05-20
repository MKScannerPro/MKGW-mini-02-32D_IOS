//
//  MKCSConnectSuccessController.h
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2024/11/01.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <MKScannerCommonModule/MKScannerBaseController.h>

NS_ASSUME_NONNULL_BEGIN

@class MKCSDeviceModel;
@interface MKCSConnectSuccessController : MKScannerBaseController

@property (nonatomic, strong)MKCSDeviceModel *deviceModel;

@end

NS_ASSUME_NONNULL_END
