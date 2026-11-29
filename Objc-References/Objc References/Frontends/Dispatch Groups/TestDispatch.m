//
//  TestDispatch.m
//  Yellow Admin
//
//  Created by Ryan on 15/6/22.
//

#import "TestDispatch.h"

@interface TestDispatch ()
@property (strong, nonatomic) IBOutlet UILabel *test;

@end

@implementation TestDispatch

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
}

- (IBAction)testbtn:(id)sender {
    [self initUI];
}


- (void)initUI {

    
// - One block method
//    NSString *myString = @"ALLL DONEEEE";
//    dispatch_group_t group = dispatch_group_create();
//
//    NSLog(@"1 entering the dispatch group");
//
//    dispatch_group_enter(group);
//    [NSThread sleepForTimeInterval:8.0];
//        NSLog(@"2 we have left the dispatch group");
//        dispatch_group_leave(group);
//
//    dispatch_group_wait(group, DISPATCH_TIME_FOREVER);
//
//    NSLog(@"3 notifying that the dispatch group is finished");
//    dispatch_async(dispatch_get_main_queue(), ^{
//        self.test.text = myString;
//    });
//    NSLog(@"4 all process are complete, we are done");


// - Multiple blocks so we can set somthing after each block
    dispatch_group_t group = dispatch_group_create();

    dispatch_group_async(group,dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_HIGH, 0), ^ {
        // block1
        NSLog(@"Block1");
        dispatch_async(dispatch_get_main_queue(), ^{
            self.test.text = @"Block1 Start";
        });
        [NSThread sleepForTimeInterval:5.0];
        dispatch_async(dispatch_get_main_queue(), ^{
            self.test.text = @"Block1 End";
        });
        NSLog(@"Block1 End");
    });


    dispatch_group_async(group,dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_HIGH, 0), ^ {
        // block2
        NSLog(@"Block2");
        dispatch_async(dispatch_get_main_queue(), ^{
            self.test.text = @"Block2 Start";
        });
        [NSThread sleepForTimeInterval:8.0];
        NSLog(@"Block2 End");
        dispatch_async(dispatch_get_main_queue(), ^{
            self.test.text = @"Block 2 End";
        });
    });

    dispatch_group_notify(group,dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_HIGH, 0), ^ {
        // block3
        NSLog(@"Block3");
        dispatch_async(dispatch_get_main_queue(), ^{
            self.test.text = @"All Block End";
        });
    });


}
/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
