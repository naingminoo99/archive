//
//  StringConcat.m
//  Objc References
//
//  Created by Ryan on 14/7/22.
//

#import "StringConcat.h"
// This is a genius macro from EthanB on StackOverflow
// It's meant to work around Obj-C's missing string concatenation operator
// answer: http://stackoverflow.com/a/16862414/2712525

#define stringConcat(...) \
    [@[__VA_ARGS__] componentsJoinedByString:@""]


@interface StringConcat ()

@end

@implementation StringConcat

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    // so now instead of this...
    NSString *str = @"things are ";
    NSString *str2 = [str stringByAppendingString:@"cool."];

    //...you can do this:
    NSString *str11 = @"things are ";
    NSString *str21 = @"really ";
    NSString *final = stringConcat(str11, str21, @"cool!");

}


@end
