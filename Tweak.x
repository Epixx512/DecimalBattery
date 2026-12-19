#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface SBUIController : NSObject
+ (id)sharedInstance;
- (float)batteryCapacity;
@end

%hook UIStatusBarBatteryPercentItemView

- (char)updateForNewData:(id)data actions:(int)actions {
    %orig;

    SBUIController *ui = [%c(SBUIController) sharedInstance];
    float precise = [ui batteryCapacity];

    NSString *newString = [NSString stringWithFormat:@"%.6f%%", precise * 100.0f];

    Ivar stringIvar = class_getInstanceVariable([self class], "_percentString");
    NSString *old = object_getIvar(self, stringIvar);
    [old release];
    object_setIvar(self, stringIvar, [newString retain]);

    [self setNeedsDisplay];

    return 0x1;
}

%end