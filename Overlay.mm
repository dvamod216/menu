#import <UIKit/UIKit.h>

@interface UnityOverlayWindow : UIWindow
@end

@implementation UnityOverlayWindow
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    UIView *hitView = [super hitTest:point withEvent:event];
    return hitView == self.rootViewController.view ? nil : hitView;
}
@end

@interface UnityOverlayViewController : UIViewController
@end

@implementation UnityOverlayViewController {
    UIButton *_floatingButton;
    UIView *_panel;
    UIStackView *_settingsStack;
    BOOL _hasPositionedButton;
}

- (void)loadView {
    self.view = [[UIView alloc] initWithFrame:UIScreen.mainScreen.bounds];
    self.view.backgroundColor = UIColor.clearColor;
    self.view.opaque = NO;

    _panel = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 268, 108)];
    _panel.backgroundColor = [UIColor colorWithWhite:0.12 alpha:0.96];
    _panel.layer.cornerRadius = 14.0;
    _panel.layer.shadowColor = UIColor.blackColor.CGColor;
    _panel.layer.shadowOpacity = 0.25;
    _panel.layer.shadowRadius = 12.0;
    _panel.layer.shadowOffset = CGSizeMake(0, 4);
    _panel.hidden = YES;
    [self.view addSubview:_panel];

    _settingsStack = [[UIStackView alloc] initWithArrangedSubviews:@[
        [self rowWithTitle:@"Diagnostic Mode 1"],
        [self rowWithTitle:@"Diagnostic Mode 2"]
    ]];
    _settingsStack.axis = UILayoutConstraintAxisVertical;
    _settingsStack.alignment = UIStackViewAlignmentFill;
    _settingsStack.distribution = UIStackViewDistributionFillEqually;
    _settingsStack.spacing = 8.0;
    _settingsStack.translatesAutoresizingMaskIntoConstraints = NO;
    [_panel addSubview:_settingsStack];

    [NSLayoutConstraint activateConstraints:@[
        [_settingsStack.leadingAnchor constraintEqualToAnchor:_panel.leadingAnchor constant:14.0],
        [_settingsStack.trailingAnchor constraintEqualToAnchor:_panel.trailingAnchor constant:-14.0],
        [_settingsStack.topAnchor constraintEqualToAnchor:_panel.topAnchor constant:12.0],
        [_settingsStack.bottomAnchor constraintEqualToAnchor:_panel.bottomAnchor constant:-12.0]
    ]];

    _floatingButton = [UIButton buttonWithType:UIButtonTypeSystem];
    _floatingButton.frame = CGRectMake(0, 0, 54, 54);
    _floatingButton.backgroundColor = [UIColor colorWithRed:0.12 green:0.48 blue:0.95 alpha:0.96];
    _floatingButton.tintColor = UIColor.whiteColor;
    _floatingButton.layer.cornerRadius = 27.0;
    _floatingButton.layer.shadowColor = UIColor.blackColor.CGColor;
    _floatingButton.layer.shadowOpacity = 0.28;
    _floatingButton.layer.shadowRadius = 8.0;
    _floatingButton.layer.shadowOffset = CGSizeMake(0, 3);
    [_floatingButton setTitle:@"≡" forState:UIControlStateNormal];
    _floatingButton.titleLabel.font = [UIFont systemFontOfSize:28 weight:UIFontWeightSemibold];
    _floatingButton.accessibilityLabel = @"Open diagnostic settings";
    [_floatingButton addTarget:self action:@selector(toggleSettings) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:_floatingButton];

    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(dragButton:)];
    pan.cancelsTouchesInView = YES;
    [_floatingButton addGestureRecognizer:pan];
}

- (UIView *)rowWithTitle:(NSString *)title {
    UIStackView *row = [[UIStackView alloc] init];
    row.axis = UILayoutConstraintAxisHorizontal;
    row.alignment = UIStackViewAlignmentCenter;
    row.distribution = UIStackViewDistributionFill;
    row.spacing = 8.0;

    UILabel *label = [[UILabel alloc] init];
    label.text = title;
    label.textColor = UIColor.whiteColor;
    label.font = [UIFont systemFontOfSize:14.0];
    label.numberOfLines = 1;

    UISwitch *toggle = [[UISwitch alloc] init];
    toggle.on = NO;
    toggle.accessibilityLabel = title;

    [row addArrangedSubview:label];
    [row addArrangedSubview:toggle];
    return row;
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];

    if (!_hasPositionedButton) {
        _floatingButton.center = CGPointMake(CGRectGetWidth(self.view.bounds) - 38.0,
                                             CGRectGetHeight(self.view.bounds) * 0.72);
        _hasPositionedButton = YES;
    }
    [self keepButtonInsideView];
    if (!_panel.hidden) {
        [self positionPanel];
    }
}

- (void)toggleSettings {
    _panel.hidden = !_panel.hidden;
    if (!_panel.hidden) {
        [self positionPanel];
    }
}

- (void)positionPanel {
    CGRect bounds = self.view.bounds;
    CGSize size = _panel.bounds.size;
    CGFloat margin = 12.0;
    CGFloat x = CGRectGetMidX(_floatingButton.frame) - size.width * 0.5;
    CGFloat y = CGRectGetMinY(_floatingButton.frame) - size.height - margin;

    if (y < margin) {
        y = CGRectGetMaxY(_floatingButton.frame) + margin;
    }
    x = MIN(MAX(margin, x), MAX(margin, CGRectGetWidth(bounds) - size.width - margin));
    y = MIN(MAX(margin, y), MAX(margin, CGRectGetHeight(bounds) - size.height - margin));
    _panel.frame = CGRectMake(x, y, size.width, size.height);
}

- (void)keepButtonInsideView {
    CGRect bounds = self.view.bounds;
    CGFloat halfWidth = CGRectGetWidth(_floatingButton.bounds) * 0.5;
    CGFloat halfHeight = CGRectGetHeight(_floatingButton.bounds) * 0.5;
    _floatingButton.center = CGPointMake(
        MIN(MAX(halfWidth, _floatingButton.center.x), MAX(halfWidth, CGRectGetWidth(bounds) - halfWidth)),
        MIN(MAX(halfHeight, _floatingButton.center.y), MAX(halfHeight, CGRectGetHeight(bounds) - halfHeight))
    );
}

- (void)dragButton:(UIPanGestureRecognizer *)pan {
    CGPoint translation = [pan translationInView:self.view];
    _floatingButton.center = CGPointMake(_floatingButton.center.x + translation.x,
                                         _floatingButton.center.y + translation.y);
    [pan setTranslation:CGPointZero inView:self.view];
    [self keepButtonInsideView];
    if (!_panel.hidden) {
        [self positionPanel];
    }
}
@end

static UnityOverlayWindow *UnityOverlayWindowInstance;

void UnityOverlayInstall(void) {
    if (![NSThread isMainThread]) {
        dispatch_async(dispatch_get_main_queue(), ^{
            UnityOverlayInstall();
        });
        return;
    }

    UIWindowScene *targetScene = nil;
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (![scene isKindOfClass:UIWindowScene.class]) {
            continue;
        }
        if (scene.activationState == UISceneActivationStateForegroundActive ||
            scene.activationState == UISceneActivationStateForegroundInactive) {
            targetScene = (UIWindowScene *)scene;
            break;
        }
    }

    if (UnityOverlayWindowInstance) {
        if (!targetScene || UnityOverlayWindowInstance.windowScene == targetScene) {
            UnityOverlayWindowInstance.hidden = NO;
            return;
        }
        UnityOverlayWindowInstance.hidden = YES;
        UnityOverlayWindowInstance = nil;
    }

    UnityOverlayWindow *window = targetScene
        ? [[UnityOverlayWindow alloc] initWithWindowScene:targetScene]
        : [[UnityOverlayWindow alloc] initWithFrame:UIScreen.mainScreen.bounds];
    window.windowLevel = UIWindowLevelAlert + 1.0;
    window.backgroundColor = UIColor.clearColor;
    window.opaque = NO;
    window.rootViewController = [[UnityOverlayViewController alloc] init];
    window.hidden = NO;
    UnityOverlayWindowInstance = window;
}
