#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <sys/ptrace.h>
#import <dlfcn.h>

extern "C" void showOverlayMenu();

%ctor {
    NSLog(@"[+] FFResearch Loaded!");
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(5.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        showOverlayMenu();
    });
}

// Bypass Anti-Debug
%hookf(int, ptrace, int request, pid_t pid, caddr_t addr, int data) {
    if (request == PT_DENY_ATTACH) return 0;
    return %orig;
}
