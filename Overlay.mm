#import <UIKit/UIKit.h>
#import "MathUtils.hpp"

static UIWindow *overlayWindow;

extern "C" void showOverlayMenu() {
    dispatch_async(dispatch_get_main_queue(), ^{
        overlayWindow = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
        overlayWindow.windowLevel = UIWindowLevelAlert + 1;
        overlayWindow.backgroundColor = [UIColor clearColor];
        overlayWindow.rootViewController = [UIViewController new];
        overlayWindow.hidden = NO;

        UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
        btn.frame = CGRectMake(20, 100, 60, 60);
        [btn setTitle:@"MENU" forState:UIControlStateNormal];
        btn.backgroundColor = [UIColor redColor];
        btn.layer.cornerRadius = 30;
        [overlayWindow.rootViewController.view addSubview:btn];
        
        UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:btn action:@selector(handlePan:)];
        [btn addGestureRecognizer:pan];
    });
}
