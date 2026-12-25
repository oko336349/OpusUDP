#import "SHMenuManager.h"
#import "SHAudioEngine.h"

@interface SHMenuManager ()
@property (nonatomic, strong) UIWindow *floatingWindow;
@property (nonatomic, strong) UIButton *floatingButton;
@end

@implementation SHMenuManager

+ (instancetype)shared {
    static SHMenuManager *inst = nil;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ inst = [[self alloc] init]; });
    return inst;
}

- (void)showFloatingButton {
    self.floatingWindow = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
    self.floatingWindow.windowLevel = UIWindowLevelAlert + 10000;
    self.floatingWindow.backgroundColor = [UIColor clearColor];

    UIViewController *vc = [[UIViewController alloc] init];
    vc.view.backgroundColor = [UIColor clearColor];
    self.floatingWindow.rootViewController = vc;

    self.floatingButton = [UIButton buttonWithType:UIButtonTypeCustom];
    self.floatingButton.frame = CGRectMake(20, 100, 56, 56);
    self.floatingButton.backgroundColor = [UIColor colorWithWhite:0.08 alpha:0.95];
    self.floatingButton.layer.cornerRadius = 28;
    self.floatingButton.layer.borderWidth = 1;
    self.floatingButton.layer.borderColor = [UIColor colorWithRed:0.79 green:0.66 blue:0.42 alpha:1.0].CGColor;
    [self.floatingButton setTitle:@"SH" forState:UIControlStateNormal];
    [self.floatingButton setTitleColor:[UIColor colorWithRed:0.79 green:0.66 blue:0.42 alpha:1.0] forState:UIControlStateNormal];
    [self.floatingButton addTarget:self action:@selector(openMenu) forControlEvents:UIControlEventTouchUpInside];

    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handlePan:)];
    [self.floatingButton addGestureRecognizer:pan];

    [vc.view addSubview:self.floatingButton];
    self.floatingWindow.hidden = NO;
}

- (void)handlePan:(UIPanGestureRecognizer *)pan {
    CGPoint translation = [pan translationInView:pan.view.superview];
    pan.view.center = CGPointMake(pan.view.center.x + translation.x, pan.view.center.y + translation.y);
    [pan setTranslation:CGPointZero inView:pan.view.superview];
}

- (void)openMenu {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Sayyid Hussein"
                                                                   message:@"الصوت اللحظي"
                                                            preferredStyle:UIAlertControllerStyleAlert];

    BOOL running = [[SHAudioEngine shared] isRunning];
    NSString *actionTitle = running ? @"إيقاف الصوت" : @"تشغيل الصوت";
    [alert addAction:[UIAlertAction actionWithTitle:actionTitle style:UIAlertActionStyleDefault handler:^(UIAlertAction *a) {
        if (running) [[SHAudioEngine shared] stop];
        else [[SHAudioEngine shared] start];
    }]];
    [alert addAction:[UIAlertAction actionWithTitle:@"إغلاق" style:UIAlertActionStyleCancel handler:nil]];

    [self.floatingWindow.rootViewController presentViewController:alert animated:YES completion:nil];
}

@end
