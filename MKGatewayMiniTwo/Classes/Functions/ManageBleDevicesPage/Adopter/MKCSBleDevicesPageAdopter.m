//
//  MKCSBleDevicesPageAdopter.m
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2026/3/5.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKCSBleDevicesPageAdopter.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCSMQTTDataManager.h"
#import "MKCSMQTTInterface.h"

#import "MKCSManageBleDevicesManager.h"

#import "MKScannerBXPButtonCRController.h"
#import "MKScannerButtonV1Controller.h"
#import "MKScannerBXPButtonController.h"
#import "MKScannerBXPCController.h"
#import "MKScannerBXPDController.h"
#import "MKScannerBXPSController.h"
#import "MKScannerBXPTController.h"
#import "MKScannerPirController.h"
#import "MKScannerTofController.h"
#import "MKScannerNormalConnectedController.h"

#import "MKCSBXPButtonCRPageModel.h"
#import "MKCSButtonPageV1Model.h"
#import "MKCSBXPButtonPageModel.h"
#import "MKCSBXPCPageModel.h"
#import "MKCSBXPDPageModel.h"
#import "MKCSBXPSPageModel.h"
#import "MKCSBXPTPageModel.h"
#import "MKCSPirPageModel.h"
#import "MKCSTofPageModel.h"
#import "MKCSNormalConnectedPageModel.h"

@implementation MKCSBleDevicesPageAdopter

+ (UIViewController *)loadBXPBCRPage {
    MKCSBXPButtonCRPageModel *model = [[MKCSBXPButtonCRPageModel alloc] init];
    MKScannerBXPButtonCRController *vc = [[MKScannerBXPButtonCRController alloc] initWithProtocol:model];
    return vc;
}

+ (UIViewController *)loadBXPBDPage {
    if ([MKScannerDeviceModelManager shared].isV2) {
        MKCSBXPButtonPageModel *model = [[MKCSBXPButtonPageModel alloc] init];
        MKScannerBXPButtonController *vc = [[MKScannerBXPButtonController alloc] initWithProtocol:model];
        return vc;
    }
    MKCSButtonPageV1Model *model = [[MKCSButtonPageV1Model alloc] init];
    MKScannerButtonV1Controller *vc = [[MKScannerButtonV1Controller alloc] initWithProtocol:model];
    return vc;
}

+ (UIViewController *)loadBXPCPage {
    MKCSBXPCPageModel *model = [[MKCSBXPCPageModel alloc] init];
    MKScannerBXPCController *vc = [[MKScannerBXPCController alloc] initWithProtocol:model];
    return vc;
}

+ (UIViewController *)loadBXPDPage {
    MKCSBXPDPageModel *model = [[MKCSBXPDPageModel alloc] init];
    MKScannerBXPDController *vc = [[MKScannerBXPDController alloc] initWithProtocol:model];
    return vc;
}

+ (UIViewController *)loadBXPSPage {
    MKCSBXPSPageModel *model = [[MKCSBXPSPageModel alloc] init];
    MKScannerBXPSController *vc = [[MKScannerBXPSController alloc] initWithProtocol:model];
    return vc;
}

+ (UIViewController *)loadBXPTPage {
    MKCSBXPTPageModel *model = [[MKCSBXPTPageModel alloc] init];
    MKScannerBXPTController *vc = [[MKScannerBXPTController alloc] initWithProtocol:model];
    return vc;
}

+ (UIViewController *)loadMKPirPage {
    MKCSPirPageModel *model = [[MKCSPirPageModel alloc] init];
    MKScannerPirController *vc = [[MKScannerPirController alloc] initWithProtocol:model];
    return vc;
}

+ (UIViewController *)loadMKTofPage {
    MKCSTofPageModel *model = [[MKCSTofPageModel alloc] init];
    MKScannerTofController *vc = [[MKScannerTofController alloc] initWithProtocol:model];
    return vc;
}

+ (UIViewController *)loadNormalConnectedPage {
    MKCSNormalConnectedPageModel *model = [[MKCSNormalConnectedPageModel alloc] init];
    MKScannerNormalConnectedController *vc = [[MKScannerNormalConnectedController alloc] initWithProtocol:model];
    return vc;
}

+ (void)connectPeripheral:(NSString *)bleMac
                     type:(MKCSManageBleDevicesType)type
                 password:(NSString *)password
                 sucBlock:(void (^)(void))sucBlock
              failedBlock:(void (^)(NSError *error))failedBlock {
    if (type == MKCSManageBleDevicesTypeBXPBD) {
        //BXP-B-D
        [self connectBXPButtonWithPassword:password
                                    bleMac:bleMac
                                  sucBlock:sucBlock
                               failedBlock:failedBlock];
        return;
    }
    if (type == MKCSManageBleDevicesTypeBXPBCR) {
        //BXP-B-CR
        [self connectBXPButtonCRWithPassword:password
                                      bleMac:bleMac
                                    sucBlock:sucBlock
                                 failedBlock:failedBlock];
        return;
    }
    if (type == MKCSManageBleDevicesTypeBXPC) {
        //BXP-C
        [self connectBXPCWithPassword:password
                               bleMac:bleMac
                             sucBlock:sucBlock
                          failedBlock:failedBlock];
        return;
    }
    if (type == MKCSManageBleDevicesTypeBXPD) {
        //BXP-D
        [self connectBXPDWithPassword:password
                               bleMac:bleMac
                             sucBlock:sucBlock
                          failedBlock:failedBlock];
        return;
    }
    if (type == MKCSManageBleDevicesTypeBXPT) {
        //BXP-T
        [self connectBXPTWithPassword:password
                               bleMac:bleMac
                             sucBlock:sucBlock
                          failedBlock:failedBlock];
        return;
    }
    if (type == MKCSManageBleDevicesTypeBXPS) {
        //BXP-S
        [self connectBXPSWithPassword:password
                               bleMac:bleMac
                             sucBlock:sucBlock
                          failedBlock:failedBlock];
        return;
    }
    if (type == MKCSManageBleDevicesTypePIR) {
        //MK Pir
        [self connectMKPirWithPassword:password
                                bleMac:bleMac
                              sucBlock:sucBlock
                           failedBlock:failedBlock];
        return;
    }
    if (type == MKCSManageBleDevicesTypeTOF) {
        //MK Tof
        [self connectMKTofWithPassword:password
                                bleMac:bleMac
                              sucBlock:sucBlock
                           failedBlock:failedBlock];
        return;
    }
    if (type == MKCSManageBleDevicesTypeOther) {
        //Normal Connected
        [self connectNormalDeviceWithBleMac:bleMac
                                   sucBlock:sucBlock
                                failedBlock:failedBlock];
        return;
    }
    if (failedBlock) {
        failedBlock([self getErrorWithMsg:@"Type error"]);
    }
}

+ (void)readConnectedDeviceInfoWithBleMac:(NSString *)bleMac
                                     type:(MKCSManageBleDevicesType)type
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    if (type == MKCSManageBleDevicesTypeBXPBD) {
        //BXP-B-D
        [self readBXPButtonDeviceInfoWithBleMac:bleMac
                                       sucBlock:sucBlock
                                    failedBlock:failedBlock];
        return;
    }
    if (type == MKCSManageBleDevicesTypeBXPBCR) {
        //BXP-B-CR
        [self readBXPButtonCRDeviceInfoWithBleMac:bleMac
                                         sucBlock:sucBlock
                                      failedBlock:failedBlock];
        return;
    }
    if (type == MKCSManageBleDevicesTypeBXPC) {
        //BXP-C
        [self readBXPCDeviceInfoWithBleMac:bleMac
                                  sucBlock:sucBlock
                               failedBlock:failedBlock];
        return;
    }
    if (type == MKCSManageBleDevicesTypeBXPD) {
        //BXP-D
        [self readBXPDDeviceInfoWithBleMac:bleMac
                                  sucBlock:sucBlock
                               failedBlock:failedBlock];
        return;
    }
    if (type == MKCSManageBleDevicesTypeBXPT) {
        //BXP-T
        [self readBXPTDeviceInfoWithBleMac:bleMac
                                  sucBlock:sucBlock
                               failedBlock:failedBlock];
        return;
    }
    if (type == MKCSManageBleDevicesTypeBXPS) {
        //BXP-S
        [self readBXPSDeviceInfoWithBleMac:bleMac
                                  sucBlock:sucBlock
                               failedBlock:failedBlock];
        return;
    }
    if (type == MKCSManageBleDevicesTypePIR) {
        //MK Pir
        [self readMKPIRDeviceInfoWithBleMac:bleMac
                                   sucBlock:sucBlock
                                failedBlock:failedBlock];
        return;
    }
    if (type == MKCSManageBleDevicesTypeTOF) {
        //MK Tof
        [self readMKTOFDeviceInfoWithBleMac:bleMac
                                   sucBlock:sucBlock
                                failedBlock:failedBlock];
        return;
    }
    if (type == MKCSManageBleDevicesTypeOther) {
        //Normal Connected
        [self readNormalDeviceInfoWithBleMac:bleMac
                                    sucBlock:sucBlock
                                 failedBlock:failedBlock];
        return;
    }
    if (failedBlock) {
        failedBlock([self getErrorWithMsg:@"Type error"]);
    }
}

#pragma mark - 连接设备
+ (void)connectBXPButtonWithPassword:(NSString *)password
                              bleMac:(NSString *)bleMac
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_connectBXPButtonWithPassword:password
                                                bleMac:bleMac
                                            macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                 topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                              sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                           failedBlock:failedBlock];
}

+ (void)connectBXPButtonCRWithPassword:(NSString *)password
                                bleMac:(NSString *)bleMac
                              sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_connectBXPButtonCRWithPassword:password
                                                  bleMac:bleMac
                                              macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                   topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                             failedBlock:failedBlock];
}

+ (void)connectBXPCWithPassword:(NSString *)password
                         bleMac:(NSString *)bleMac
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_connectBXPCWithPassword:password
                                           bleMac:bleMac
                                       macAddress:[MKScannerDeviceModelManager shared].macAddress
                                            topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                         sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                      failedBlock:failedBlock];
}

+ (void)connectBXPDWithPassword:(NSString *)password
                         bleMac:(NSString *)bleMac
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_connectBXPDWithPassword:password
                                           bleMac:bleMac
                                       macAddress:[MKScannerDeviceModelManager shared].macAddress
                                            topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                         sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                      failedBlock:failedBlock];
}

+ (void)connectBXPTWithPassword:(NSString *)password
                         bleMac:(NSString *)bleMac
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_connectBXPTWithPassword:password
                                           bleMac:bleMac
                                       macAddress:[MKScannerDeviceModelManager shared].macAddress
                                            topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                         sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                      failedBlock:failedBlock];
}

+ (void)connectBXPSWithPassword:(NSString *)password
                         bleMac:(NSString *)bleMac
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_connectBXPSWithPassword:password
                                           bleMac:bleMac
                                       macAddress:[MKScannerDeviceModelManager shared].macAddress
                                            topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                         sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                      failedBlock:failedBlock];
}

+ (void)connectMKPirWithPassword:(NSString *)password
                          bleMac:(NSString *)bleMac
                        sucBlock:(void (^)(void))sucBlock
                     failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_connectMKPirWithPassword:password
                                            bleMac:bleMac
                                        macAddress:[MKScannerDeviceModelManager shared].macAddress
                                             topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                          sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                       failedBlock:failedBlock];
}

+ (void)connectMKTofWithPassword:(NSString *)password
                          bleMac:(NSString *)bleMac
                        sucBlock:(void (^)(void))sucBlock
                     failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_connectMKTofWithPassword:password
                                            bleMac:bleMac
                                        macAddress:[MKScannerDeviceModelManager shared].macAddress
                                             topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                          sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                       failedBlock:failedBlock];
}

+ (void)connectNormalDeviceWithBleMac:(NSString *)bleMac
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_connectNormalBleDeviceWithBleMac:bleMac
                                                macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                     topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                  sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                               failedBlock:failedBlock];
}

#pragma mark - 读取设备信息
+ (void)readBXPButtonDeviceInfoWithBleMac:(NSString *)bleMac
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_readBXPButtonConnectedDeviceInfoWithBleMacAddress:bleMac
                                                                 macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                      topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                                   sucBlock:^(id  _Nonnull returnData) {
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                                failedBlock:failedBlock];
}

+ (void)readBXPButtonCRDeviceInfoWithBleMac:(NSString *)bleMac
                                   sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_readBXPButtonCRConnectedDeviceInfoWithBleMacAddress:bleMac
                                                                   macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                        topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                                     sucBlock:^(id  _Nonnull returnData) {
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                                  failedBlock:failedBlock];
}

+ (void)readBXPCDeviceInfoWithBleMac:(NSString *)bleMac
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_readBXPCConnectedDeviceInfoWithBleMacAddress:bleMac
                                                            macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                 topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                              sucBlock:^(id  _Nonnull returnData) {
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                           failedBlock:failedBlock];
}

+ (void)readBXPDDeviceInfoWithBleMac:(NSString *)bleMac
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_readBXPDConnectedDeviceInfoWithBleMacAddress:bleMac
                                                            macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                 topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                              sucBlock:^(id  _Nonnull returnData) {
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                           failedBlock:failedBlock];
}

+ (void)readBXPTDeviceInfoWithBleMac:(NSString *)bleMac
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_readBXPTConnectedDeviceInfoWithBleMacAddress:bleMac
                                                            macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                 topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                              sucBlock:^(id  _Nonnull returnData) {
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                           failedBlock:failedBlock];
}

+ (void)readBXPSDeviceInfoWithBleMac:(NSString *)bleMac
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_readBXPSConnectedDeviceInfoWithBleMacAddress:bleMac
                                                            macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                 topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                              sucBlock:^(id  _Nonnull returnData) {
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                           failedBlock:failedBlock];
}

+ (void)readMKPIRDeviceInfoWithBleMac:(NSString *)bleMac
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_readMKPirConnectedDeviceInfoWithBleMacAddress:bleMac
                                                             macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                  topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                               sucBlock:^(id  _Nonnull returnData) {
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                            failedBlock:failedBlock];
}

+ (void)readMKTOFDeviceInfoWithBleMac:(NSString *)bleMac
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_readMKTofConnectedDeviceInfoWithBleMacAddress:bleMac
                                                             macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                  topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                               sucBlock:^(id  _Nonnull returnData) {
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                            failedBlock:failedBlock];
}

+ (void)readNormalDeviceInfoWithBleMac:(NSString *)bleMac
                              sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCSMQTTInterface cs_readNormalConnectedDeviceInfoWithBleMacAddress:bleMac
                                                              macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                   topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                                sucBlock:^(id  _Nonnull returnData) {
        [MKCSManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                             failedBlock:failedBlock];
}

+ (NSError *)getErrorWithMsg:(NSString *)msg {
    NSError *error = [[NSError alloc] initWithDomain:@"com.moko.ManageBleDevicesManager"
                                                code:-99
                                            userInfo:@{@"errorInfo":msg}];
    return error;
}

@end
