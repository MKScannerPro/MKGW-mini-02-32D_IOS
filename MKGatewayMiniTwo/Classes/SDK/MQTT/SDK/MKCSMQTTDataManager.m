//
//  MKCSMQTTDataManager.m
//  MKGatewayMiniTwo_Example
//
//  Created by aa on 2024/11/01.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKCSMQTTDataManager.h"

#import "MKMacroDefines.h"

#import "MKScannerMQTTServerManager.h"

#import "MQTT/MKMQTTServerManager.h"

#import "MKCSServerParamsModel.h"

#import "MKCSMQTTOperation.h"

NSString *const MKCSMQTTSessionManagerStateChangedNotification = @"MKCSMQTTSessionManagerStateChangedNotification";

NSString *const MKCSReceiveDeviceOnlineNotification = @"MKCSReceiveDeviceOnlineNotification";
NSString *const MKCSReceiveDeviceNetStateNotification = @"MKCSReceiveDeviceNetStateNotification";
NSString *const MKCSReceiveDeviceOTAResultNotification = @"MKCSReceiveDeviceOTAResultNotification";
NSString *const MKCSReceiveDeviceNpcOTAResultNotification = @"MKCSReceiveDeviceNpcOTAResultNotification";
NSString *const MKCSReceiveDeviceResetByButtonNotification = @"MKCSReceiveDeviceResetByButtonNotification";
NSString *const MKCSReceiveDeviceUpdateEapCertsResultNotification = @"MKCSReceiveDeviceUpdateEapCertsResultNotification";
NSString *const MKCSReceiveDeviceUpdateMqttCertsResultNotification = @"MKCSReceiveDeviceUpdateMqttCertsResultNotification";

NSString *const MKCSReceiveDeviceDatasNotification = @"MKCSReceiveDeviceDatasNotification";
NSString *const MKCSReceiveGatewayDisconnectBXPButtonNotification = @"MKCSReceiveGatewayDisconnectBXPButtonNotification";
NSString *const MKCSReceiveGatewayDisconnectDeviceNotification = @"MKCSReceiveGatewayDisconnectDeviceNotification";
NSString *const MKCSReceiveGatewayConnectedDeviceDatasNotification = @"MKCSReceiveGatewayConnectedDeviceDatasNotification";

NSString *const MKCSReceiveBxpButtonDfuProgressNotification = @"MKCSReceiveBxpButtonDfuProgressNotification";
NSString *const MKCSReceiveBxpButtonDfuResultNotification = @"MKCSReceiveBxpButtonDfuResultNotification";
NSString *const MKCSReceiveBxpDfuFailedNotification = @"MKCSReceiveBxpDfuFailedNotification";

NSString *const MKCSReceiveDeviceOfflineNotification = @"MKCSReceiveDeviceOfflineNotification";

NSString *const MKCSReceiveBXPBtnAccDataNotification = @"MKCSReceiveBXPBtnAccDataNotification";

NSString *const MKCSReceiveBXPBtnCRAccDataNotification = @"MKCSReceiveBXPBtnCRAccDataNotification";
NSString *const MKCSReceiveBXPBtnCRAlarmEventDataNotification = @"MKCSReceiveBXPBtnCRAlarmEventDataNotification";

NSString *const MKCSReceiveBXPCRealTimeHTDataNotification = @"MKCSReceiveBXPCRealTimeHTDataNotification";
NSString *const MKCSReceiveBXPCAccDataNotification = @"MKCSReceiveBXPCAccDataNotification";
NSString *const MKCSReceiveBXPCHistoricalHTDataNotification = @"MKCSReceiveBXPCHistoricalHTDataNotification";

NSString *const MKCSReceiveBXPDAccDataNotification = @"MKCSReceiveBXPDAccDataNotification";

NSString *const MKCSReceiveBXPTAccDataNotification = @"MKCSReceiveBXPTAccDataNotification";

NSString *const MKCSReceiveBXPSRealTimeHTDataNotification = @"MKCSReceiveBXPSRealTimeHTDataNotification";
NSString *const MKCSReceiveBXPSAccDataNotification = @"MKCSReceiveBXPSAccDataNotification";
NSString *const MKCSReceiveBXPSHistoricalHTDataNotification = @"MKCSReceiveBXPSHistoricalHTDataNotification";

NSString *const MKCSReceiveMKPirSensorDataNotification = @"MKCSReceiveMKPirSensorDataNotification";

NSString *const MKCSReceiveMKTofAccDataNotification = @"MKCSReceiveMKTofAccDataNotification";
NSString *const MKCSReceiveMKTofDistanceDataNotification = @"MKCSReceiveMKTofDistanceDataNotification";


static MKCSMQTTDataManager *manager = nil;
static dispatch_once_t onceToken;

@interface MKCSMQTTDataManager ()

@property (nonatomic, strong)NSOperationQueue *operationQueue;

@end

@implementation MKCSMQTTDataManager

- (instancetype)init {
    if (self = [super init]) {
        [[MKScannerMQTTServerManager shared] loadDataManager:self];
        [MKScannerMQTTServerManager shared].serverParamsModel = [[MKCSServerParamsModel alloc] init];
        [MKScannerMQTTServerManager shared].mqttLogName = @"RemoteGatewayMeteringLogData";
    }
    return self;
}

+ (MKCSMQTTDataManager *)shared {
    dispatch_once(&onceToken, ^{
        if (!manager) {
            manager = [MKCSMQTTDataManager new];
        }
    });
    return manager;
}

+ (void)singleDealloc {
    [[MKScannerMQTTServerManager shared] removeDataManager:manager];
    onceToken = 0;
    manager = nil;
}

#pragma mark - MKScannerServerManagerProtocol
- (void)mk_scanner_didReceiveMessage:(NSDictionary *)data onTopic:(NSString *)topic {
    if (!ValidDict(data) || !ValidNum(data[@"msg_id"]) || !ValidStr(data[@"device_info"][@"mac"])) {
        return;
    }
    NSInteger msgID = [data[@"msg_id"] integerValue];
    NSString *macAddress = data[@"device_info"][@"mac"];
    //无论是什么消息，都抛出该通知，证明设备在线
    [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveDeviceOnlineNotification
                                                        object:nil
                                                      userInfo:@{@"macAddress":macAddress}];
    if (msgID == 3004) {
        //上报的网络状态
        NSDictionary *resultDic = @{
            @"macAddress":macAddress,
            @"data":data[@"data"]
        };
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveDeviceNetStateNotification
                                                            object:nil
                                                          userInfo:resultDic];
        return;
    }
    if (msgID == 3007) {
        //固件升级结果
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveDeviceOTAResultNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3014) {
        //设备通过按键恢复出厂设置
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveDeviceResetByButtonNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3018) {
        //NCP固件升级结果
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveDeviceNpcOTAResultNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3022) {
        //EAP证书更新结果
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveDeviceUpdateEapCertsResultNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3032) {
        //MQTT证书更新结果
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveDeviceUpdateMqttCertsResultNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3070) {
        //扫描到的数据
        if ([self.dataDelegate respondsToSelector:@selector(mk_cs_receiveDeviceDatas:)]) {
            [self.dataDelegate mk_cs_receiveDeviceDatas:data];
        }
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveDeviceDatasNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3108) {
        //网关与已连接的BXP-Button设备断开了链接，非主动断开
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveGatewayDisconnectBXPButtonNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3117) {
        //BXP-B-D 三轴数据通知
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveBXPBtnAccDataNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3166) {
        //BXP-B-CR 三轴数据通知
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveBXPBtnCRAccDataNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3173) {
        //BXP-B-CR 触发记录数据通知
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveBXPBtnCRAlarmEventDataNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3203 || msgID == 3206) {
        //BXP-Button升级进度    3206是MKCS3 V2
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveBxpButtonDfuProgressNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3204 || msgID == 3207) {
        //BXP-Button升级结果 3207是MKCS3 V2
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveBxpButtonDfuResultNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3208) {
        //MKCS3 V2 dfu升级完成
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveBxpDfuFailedNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3302) {
        //网关与已连接的蓝牙设备断开了链接，非主动断开
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveGatewayDisconnectDeviceNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3311) {
        //网关接收到已连接的蓝牙设备的数据
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveGatewayConnectedDeviceDatasNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3358) {
        //BXP-C 实时温湿度数据通知
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveBXPCRealTimeHTDataNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3361) {
        //BXP-C 三轴数据通知
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveBXPCAccDataNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    
    if (msgID == 3364) {
        //BXP-C 历史温湿度数据通知
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveBXPCHistoricalHTDataNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    
    if (msgID == 3416) {
        //BXP-D 三轴数据通知
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveBXPDAccDataNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3468) {
        //BXP-T 三轴数据通知
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveBXPTAccDataNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3508) {
        //BXP-S 实时温湿度数据通知
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveBXPSRealTimeHTDataNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3511) {
        //BXP-S 三轴数据通知
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveBXPSAccDataNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    
    if (msgID == 3514) {
        //BXP-S 历史温湿度数据通知
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveBXPSHistoricalHTDataNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    
    if (msgID == 3558) {
        //MK Pir传感器数据
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveMKPirSensorDataNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3608) {
        //MK Tof 三轴数据通知
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveMKTofAccDataNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3625) {
        //MK Tof 距离通知
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveMKTofDistanceDataNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    if (msgID == 3999) {
        //遗嘱，设备离线
        [[NSNotificationCenter defaultCenter] postNotificationName:MKCSReceiveDeviceOfflineNotification
                                                            object:nil
                                                          userInfo:data];
        return;
    }
    @synchronized(self.operationQueue) {
        NSArray *operations = [self.operationQueue.operations copy];
        for (NSOperation <MKCSMQTTOperationProtocol>*operation in operations) {
            if (operation.executing) {
                [operation didReceiveMessage:data onTopic:topic];
                break;
            }
        }
    }
}

- (void)mk_scanner_didChangeState:(MKScannerMQTTSessionManagerState)newState {
    [[NSNotificationCenter defaultCenter] postNotificationName:MKCSMQTTSessionManagerStateChangedNotification object:nil];
}

#pragma mark - public method
- (NSString *)currentSubscribeTopic {
    return [MKScannerMQTTServerManager shared].serverParams.subscribeTopic;
}

- (NSString *)currentPublishedTopic {
    return [MKScannerMQTTServerManager shared].serverParams.publishTopic;
}

- (id<MKScannerServerParamsProtocol>)currentServerParams {
    return [MKScannerMQTTServerManager shared].currentServerParams;
}

- (BOOL)saveServerParams:(id <MKScannerServerParamsProtocol>)protocol {
    return [[MKScannerMQTTServerManager shared] saveServerParams:protocol];
}

- (BOOL)clearLocalData {
    return [[MKScannerMQTTServerManager shared] clearLocalData];
}

- (BOOL)connect {
    return [[MKScannerMQTTServerManager shared] connect];
}

- (void)disconnect {
    if (self.operationQueue.operations.count > 0) {
        [self.operationQueue cancelAllOperations];
    }
    [[MKScannerMQTTServerManager shared] disconnect];
}

- (void)subscriptions:(NSArray <NSString *>*)topicList {
    [[MKScannerMQTTServerManager shared] subscriptions:topicList];
}

- (void)unsubscriptions:(NSArray <NSString *>*)topicList {
    [[MKScannerMQTTServerManager shared] unsubscriptions:topicList];
}

- (void)clearAllSubscriptions {
    [[MKScannerMQTTServerManager shared] clearAllSubscriptions];
}

- (MKScannerMQTTSessionManagerState)state {
    return [MKScannerMQTTServerManager shared].state;
}

- (void)sendData:(NSDictionary *)data
           topic:(NSString *)topic
      macAddress:(NSString *)macAddress
          taskID:(mk_cs_serverOperationID)taskID
        sucBlock:(void (^)(id returnData))sucBlock
     failedBlock:(void (^)(NSError *error))failedBlock {
    MKCSMQTTOperation *operation = [self generateOperationWithTaskID:taskID
                                                               topic:topic
                                                          macAddress:macAddress
                                                                data:data
                                                            sucBlock:sucBlock
                                                         failedBlock:failedBlock];
    if (!operation) {
        return;
    }
    [self.operationQueue addOperation:operation];
}

- (void)sendData:(NSDictionary *)data
           topic:(NSString *)topic
      macAddress:(NSString *)macAddress
          taskID:(mk_cs_serverOperationID)taskID
         timeout:(NSInteger)timeout
        sucBlock:(void (^)(id returnData))sucBlock
     failedBlock:(void (^)(NSError *error))failedBlock {
    MKCSMQTTOperation *operation = [self generateOperationWithTaskID:taskID
                                                               topic:topic
                                                          macAddress:macAddress
                                                                data:data
                                                            sucBlock:sucBlock
                                                         failedBlock:failedBlock];
    if (!operation) {
        return;
    }
    operation.operationTimeout = timeout;
    [self.operationQueue addOperation:operation];
}

#pragma mark - private method

- (MKCSMQTTOperation *)generateOperationWithTaskID:(mk_cs_serverOperationID)taskID
                                              topic:(NSString *)topic
                                        macAddress:(NSString *)macAddress
                                               data:(NSDictionary *)data
                                           sucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    if (!ValidDict(data)) {
        [self operationFailedBlockWithMsg:@"The data sent to the device cannot be empty" failedBlock:failedBlock];
        return nil;
    }
    if (!ValidStr(topic) || topic.length > 128) {
        [self operationFailedBlockWithMsg:@"Topic error" failedBlock:failedBlock];
        return nil;
    }
    if ([MKMQTTServerManager shared].managerState != MKMQTTSessionManagerStateConnected) {
        [self operationFailedBlockWithMsg:@"MTQQ Server disconnect" failedBlock:failedBlock];
        return nil;
    }
    __weak typeof(self) weakSelf = self;
    MKCSMQTTOperation *operation = [[MKCSMQTTOperation alloc] initOperationWithID:taskID macAddress:macAddress commandBlock:^{
        [[MKScannerMQTTServerManager shared] sendData:data topic:topic sucBlock:^{

        } failedBlock:^(NSError * _Nonnull error) {

        }];
    } completeBlock:^(NSError * _Nonnull error, id  _Nonnull returnData) {
        __strong typeof(self) sself = weakSelf;
        if (error) {
            moko_dispatch_main_safe(^{
                if (failedBlock) {
                    failedBlock(error);
                }
            });
            return ;
        }
        if (!returnData) {
            [sself operationFailedBlockWithMsg:@"Request data error" failedBlock:failedBlock];
            return ;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock(returnData);
            }
        });
    }];
    return operation;
}

- (void)operationFailedBlockWithMsg:(NSString *)message failedBlock:(void (^)(NSError *error))failedBlock {
    NSError *error = [[NSError alloc] initWithDomain:@"com.moko.RGMQTTDataManager"
                                                code:-999
                                            userInfo:@{@"errorInfo":message}];
    moko_dispatch_main_safe(^{
        if (failedBlock) {
            failedBlock(error);
        }
    });
}

#pragma mark - getter
- (NSOperationQueue *)operationQueue{
    if (!_operationQueue) {
        _operationQueue = [[NSOperationQueue alloc] init];
        _operationQueue.maxConcurrentOperationCount = 1;
    }
    return _operationQueue;
}

@end
