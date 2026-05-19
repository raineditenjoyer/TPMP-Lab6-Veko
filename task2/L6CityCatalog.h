#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface L6CityCatalog : NSObject

+ (NSArray<NSString *> *)allKeys;
+ (NSString *)normalizeKeyFromUserInput:(NSString *)raw;
+ (nullable NSDictionary *)recordForKey:(NSString *)cityKey;
+ (UIColor *)indicatorColorForTemperatureCelsius:(NSInteger)temp;

@end

NS_ASSUME_NONNULL_END
