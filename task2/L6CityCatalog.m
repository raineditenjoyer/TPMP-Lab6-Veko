#import "L6CityCatalog.h"

@implementation L6CityCatalog

+ (NSArray<NSDictionary *> *)records {
    static NSArray<NSDictionary *> *items;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        items = @[
            @{ @"key" : @"vilnius",
               @"temp" : @(-2),
               @"countryKey" : @"country_lithuania",
               @"coat" : @"coat_vilnius" },
            @{ @"key" : @"kaunas",
               @"temp" : @1,
               @"countryKey" : @"country_lithuania",
               @"coat" : @"coat_kaunas" },
            @{ @"key" : @"warsaw",
               @"temp" : @5,
               @"countryKey" : @"country_poland",
               @"coat" : @"coat_warsaw" },
            @{ @"key" : @"krakow",
               @"temp" : @7,
               @"countryKey" : @"country_poland",
               @"coat" : @"coat_krakow" },
            @{ @"key" : @"riga",
               @"temp" : @0,
               @"countryKey" : @"country_latvia",
               @"coat" : @"coat_riga" },
            @{ @"key" : @"daugavpils",
               @"temp" : @(-3),
               @"countryKey" : @"country_latvia",
               @"coat" : @"coat_daugavpils" },
        ];
    });
    return items;
}

+ (NSArray<NSString *> *)allKeys {
    NSMutableArray<NSString *> *keys = [NSMutableArray array];
    for (NSDictionary *row in [self records]) {
        [keys addObject:row[@"key"]];
    }
    return [keys copy];
}

+ (NSString *)normalizeKeyFromUserInput:(NSString *)raw {
    NSString *trim = [raw stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    return trim.lowercaseString;
}

+ (nullable NSDictionary *)recordForKey:(NSString *)cityKey {
    NSString *target = cityKey.lowercaseString;
    for (NSDictionary *row in [self records]) {
        if ([row[@"key"] isEqualToString:target]) {
            return row;
        }
    }
    return nil;
}

+ (UIColor *)indicatorColorForTemperatureCelsius:(NSInteger)temp {
    if (temp < 0) {
        return [UIColor systemBlueColor];
    }
    if (temp < 10) {
        return [UIColor systemTealColor];
    }
    if (temp < 20) {
        return [UIColor systemGreenColor];
    }
    if (temp < 30) {
        return [UIColor systemOrangeColor];
    }
    return [UIColor systemRedColor];
}

@end
