#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

// ============================================================================
// إعدادات الحقوق والروابط (يمكنك تعديلها بسهولة في أي وقت)
// ============================================================================
static NSString *const kTurathTitle               = @"تراث | Turath";
static NSString *const kTurathSubtitle            = @"تم توفير هذا التطبيق بواسطة قناة تراث.\nانضم إلينا للحصول على أحدث التطبيقات والتحديثات:";
static NSString *const kTurathFooterHandle        = @"@turath_st";

static NSString *const kTurathTelegramButtonTitle = @"قناة تليغرام";
static NSString *const kTurathTelegramURL         = @"tg://resolve?domain=turath_st";
static NSString *const kTurathTelegramFallbackURL = @"https://t.me/turath_st";

static NSString *const kTurathWhatsAppButtonTitle = @"كروب واتساب";
static NSString *const kTurathWhatsAppURL         = @"https://chat.whatsapp.com/DoM6Jaojd7y76V5D9zKjOX?s=cl&p=i&iam=2";

static NSString *const kTurathDismissButtonTitle  = @"متابعة للتطبيق";
// ============================================================================

@interface TurathCreditsViewController : UIViewController <UIGestureRecognizerDelegate>
@property (nonatomic, strong) UIVisualEffectView *blurBackdrop;
@property (nonatomic, strong) UIView *dimOverlay;
@property (nonatomic, strong) UIView *cardView;
@end

@implementation TurathCreditsViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];
    self.view.semanticContentAttribute = UISemanticContentAttributeForceRightToLeft;

    [self setupBackdrop];
    [self setupCard];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    self.blurBackdrop.alpha = 0.0;
    self.dimOverlay.alpha = 0.0;
    self.cardView.alpha = 0.0;
    self.cardView.transform = CGAffineTransformMakeScale(0.88, 0.88);
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [UIView animateWithDuration:0.34
                          delay:0.0
         usingSpringWithDamping:0.82
          initialSpringVelocity:0.6
                        options:UIViewAnimationOptionCurveEaseOut
                     animations:^{
        self.blurBackdrop.alpha = 1.0;
        self.dimOverlay.alpha = 1.0;
        self.cardView.alpha = 1.0;
        self.cardView.transform = CGAffineTransformIdentity;
    } completion:nil];
}

- (void)setupBackdrop {
    UIBlurEffect *blur = [UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterialDark];
    self.blurBackdrop = [[UIVisualEffectView alloc] initWithEffect:blur];
    self.blurBackdrop.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.blurBackdrop];

    self.dimOverlay = [[UIView alloc] init];
    self.dimOverlay.translatesAutoresizingMaskIntoConstraints = NO;
    self.dimOverlay.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.32];
    [self.view addSubview:self.dimOverlay];

    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dismissAnimated)];
    tap.delegate = self;
    [self.dimOverlay addGestureRecognizer:tap];

    [NSLayoutConstraint activateConstraints:@[
        [self.blurBackdrop.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.blurBackdrop.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        [self.blurBackdrop.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.blurBackdrop.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],

        [self.dimOverlay.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.dimOverlay.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        [self.dimOverlay.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.dimOverlay.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor]
    ]];
}

- (void)setupCard {
    self.cardView = [[UIView alloc] init];
    self.cardView.translatesAutoresizingMaskIntoConstraints = NO;
    self.cardView.semanticContentAttribute = UISemanticContentAttributeForceRightToLeft;
    self.cardView.backgroundColor = [UIColor secondarySystemBackgroundColor];
    self.cardView.layer.cornerRadius = 24.0;
    self.cardView.layer.cornerCurve = kCACornerCurveContinuous;
    self.cardView.layer.borderWidth = 1.0;
    self.cardView.layer.borderColor = [[UIColor separatorColor] colorWithAlphaComponent:0.35].CGColor;
    self.cardView.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cardView.layer.shadowOpacity = 0.25;
    self.cardView.layer.shadowRadius = 24.0;
    self.cardView.layer.shadowOffset = CGSizeMake(0, 12);
    [self.view addSubview:self.cardView];

    // Badge Icon
    UIView *badgeCircle = [[UIView alloc] init];
    badgeCircle.translatesAutoresizingMaskIntoConstraints = NO;
    badgeCircle.backgroundColor = [UIColor colorWithRed:0.39 green:0.28 blue:0.96 alpha:0.15];
    badgeCircle.layer.cornerRadius = 32.0;

    UIImageSymbolConfiguration *iconConfig = [UIImageSymbolConfiguration configurationWithPointSize:28 weight:UIImageSymbolWeightSemibold];
    UIImageView *badgeIcon = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"checkmark.seal.fill" withConfiguration:iconConfig]];
    badgeIcon.translatesAutoresizingMaskIntoConstraints = NO;
    badgeIcon.tintColor = [UIColor colorWithRed:0.39 green:0.28 blue:0.96 alpha:1.0];
    [badgeCircle addSubview:badgeIcon];

    [NSLayoutConstraint activateConstraints:@[
        [badgeCircle.widthAnchor constraintEqualToConstant:64.0],
        [badgeCircle.heightAnchor constraintEqualToConstant:64.0],
        [badgeIcon.centerXAnchor constraintEqualToAnchor:badgeCircle.centerXAnchor],
        [badgeIcon.centerYAnchor constraintEqualToAnchor:badgeCircle.centerYAnchor]
    ]];

    // Title Label
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = kTurathTitle;
    titleLabel.font = [UIFont systemFontOfSize:21.0 weight:UIFontWeightBold];
    titleLabel.textColor = [UIColor labelColor];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.numberOfLines = 1;

    // Subtitle Label
    UILabel *subtitleLabel = [[UILabel alloc] init];
    subtitleLabel.text = kTurathSubtitle;
    subtitleLabel.font = [UIFont systemFontOfSize:14.5 weight:UIFontWeightRegular];
    subtitleLabel.textColor = [UIColor secondaryLabelColor];
    subtitleLabel.textAlignment = NSTextAlignmentCenter;
    subtitleLabel.numberOfLines = 0;

    // Telegram Button
    UIButton *telegramButton = [self buildSocialButtonWithTitle:kTurathTelegramButtonTitle
                                                     symbolName:@"paperplane.fill"
                                                backgroundColor:[UIColor colorWithRed:0.13 green:0.62 blue:0.85 alpha:1.0]
                                                         action:@selector(openTelegram)];

    // WhatsApp Button
    UIButton *whatsappButton = [self buildSocialButtonWithTitle:kTurathWhatsAppButtonTitle
                                                     symbolName:@"message.fill"
                                                backgroundColor:[UIColor colorWithRed:0.15 green:0.75 blue:0.38 alpha:1.0]
                                                         action:@selector(openWhatsApp)];

    // Dismiss Button
    UIButton *dismissButton = [UIButton buttonWithType:UIButtonTypeSystem];
    dismissButton.translatesAutoresizingMaskIntoConstraints = NO;
    [dismissButton setTitle:kTurathDismissButtonTitle forState:UIControlStateNormal];
    [dismissButton setTitleColor:[UIColor labelColor] forState:UIControlStateNormal];
    dismissButton.titleLabel.font = [UIFont systemFontOfSize:15.5 weight:UIFontWeightSemibold];
    dismissButton.backgroundColor = [UIColor tertiarySystemFillColor];
    dismissButton.layer.cornerRadius = 14.0;
    dismissButton.layer.cornerCurve = kCACornerCurveContinuous;
    [dismissButton addTarget:self action:@selector(dismissAnimated) forControlEvents:UIControlEventTouchUpInside];
    [dismissButton.heightAnchor constraintEqualToConstant:46.0].active = YES;

    // Handle Footer
    UILabel *footerLabel = [[UILabel alloc] init];
    footerLabel.text = kTurathFooterHandle;
    footerLabel.font = [UIFont monospacedSystemFontOfSize:12.0 weight:UIFontWeightMedium];
    footerLabel.textColor = [UIColor tertiaryLabelColor];
    footerLabel.textAlignment = NSTextAlignmentCenter;

    // Buttons Stack
    UIStackView *buttonsStack = [[UIStackView alloc] initWithArrangedSubviews:@[telegramButton, whatsappButton, dismissButton]];
    buttonsStack.axis = UILayoutConstraintAxisVertical;
    buttonsStack.spacing = 10.0;
    buttonsStack.alignment = UIStackViewAlignmentFill;
    buttonsStack.translatesAutoresizingMaskIntoConstraints = NO;

    // Main Vertical Stack
    UIStackView *mainStack = [[UIStackView alloc] initWithArrangedSubviews:@[badgeCircle, titleLabel, subtitleLabel, buttonsStack, footerLabel]];
    mainStack.axis = UILayoutConstraintAxisVertical;
    mainStack.alignment = UIStackViewAlignmentCenter;
    mainStack.spacing = 12.0;
    mainStack.translatesAutoresizingMaskIntoConstraints = NO;
    [mainStack setCustomSpacing:14.0 afterView:badgeCircle];
    [mainStack setCustomSpacing:6.0 afterView:titleLabel];
    [mainStack setCustomSpacing:20.0 afterView:subtitleLabel];
    [mainStack setCustomSpacing:12.0 afterView:buttonsStack];
    [self.cardView addSubview:mainStack];

    NSLayoutConstraint *widthConstraint = [self.cardView.widthAnchor constraintLessThanOrEqualToConstant:340.0];
    widthConstraint.priority = UILayoutPriorityRequired;

    [NSLayoutConstraint activateConstraints:@[
        [self.cardView.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.cardView.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [self.cardView.leadingAnchor constraintGreaterThanOrEqualToAnchor:self.view.leadingAnchor constant:24.0],
        [self.cardView.trailingAnchor constraintLessThanOrEqualToAnchor:self.view.trailingAnchor constant:-24.0],
        widthConstraint,

        [mainStack.topAnchor constraintEqualToAnchor:self.cardView.topAnchor constant:24.0],
        [mainStack.bottomAnchor constraintEqualToAnchor:self.cardView.bottomAnchor constant:-18.0],
        [mainStack.leadingAnchor constraintEqualToAnchor:self.cardView.leadingAnchor constant:20.0],
        [mainStack.trailingAnchor constraintEqualToAnchor:self.cardView.trailingAnchor constant:-20.0],

        [buttonsStack.leadingAnchor constraintEqualToAnchor:mainStack.leadingAnchor],
        [buttonsStack.trailingAnchor constraintEqualToAnchor:mainStack.trailingAnchor],
        [subtitleLabel.leadingAnchor constraintEqualToAnchor:mainStack.leadingAnchor constant:4.0],
        [subtitleLabel.trailingAnchor constraintEqualToAnchor:mainStack.trailingAnchor constant:-4.0]
    ]];
}

- (UIButton *)buildSocialButtonWithTitle:(NSString *)title
                              symbolName:(NSString *)symbolName
                         backgroundColor:(UIColor *)backgroundColor
                                  action:(SEL)action {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    button.translatesAutoresizingMaskIntoConstraints = NO;
    button.semanticContentAttribute = UISemanticContentAttributeForceRightToLeft;

    UIImageSymbolConfiguration *symConfig = [UIImageSymbolConfiguration configurationWithPointSize:16.0 weight:UIImageSymbolWeightSemibold];
    UIImage *icon = [UIImage systemImageNamed:symbolName withConfiguration:symConfig];

    if (@available(iOS 15.0, *)) {
        UIButtonConfiguration *config = [UIButtonConfiguration filledButtonConfiguration];
        config.title = title;
        config.image = icon;
        config.imagePadding = 8.0;
        config.baseBackgroundColor = backgroundColor;
        config.baseForegroundColor = [UIColor whiteColor];
        config.cornerStyle = UIButtonConfigurationCornerStyleFixed;
        config.background.cornerRadius = 14.0;
        config.titleTextAttributesTransformer = ^NSDictionary<NSAttributedStringKey, id> *(NSDictionary<NSAttributedStringKey, id> *incoming) {
            NSMutableDictionary *attrs = [incoming mutableCopy];
            attrs[NSFontAttributeName] = [UIFont systemFontOfSize:16.0 weight:UIFontWeightBold];
            return attrs;
        };
        button.configuration = config;
    } else {
        button.backgroundColor = backgroundColor;
        button.tintColor = [UIColor whiteColor];
        button.layer.cornerRadius = 14.0;
        button.layer.cornerCurve = kCACornerCurveContinuous;
        [button setTitle:title forState:UIControlStateNormal];
        [button setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        [button setImage:icon forState:UIControlStateNormal];
        button.titleLabel.font = [UIFont systemFontOfSize:16.0 weight:UIFontWeightBold];
    }

    [button addTarget:self action:action forControlEvents:UIControlEventTouchUpInside];
    [button.heightAnchor constraintEqualToConstant:50.0].active = YES;
    return button;
}

- (void)openTelegram {
    UIImpactFeedbackGenerator *haptic = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight];
    [haptic impactOccurred];

    NSURL *tgURL = [NSURL URLWithString:kTurathTelegramURL];
    NSURL *webURL = [NSURL URLWithString:kTurathTelegramFallbackURL];
    UIApplication *app = [UIApplication sharedApplication];

    if (tgURL) {
        [app openURL:tgURL options:@{} completionHandler:^(BOOL success) {
            if (!success && webURL) {
                [app openURL:webURL options:@{} completionHandler:nil];
            }
        }];
    } else if (webURL) {
        [app openURL:webURL options:@{} completionHandler:nil];
    }
}

- (void)openWhatsApp {
    UIImpactFeedbackGenerator *haptic = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight];
    [haptic impactOccurred];

    NSURL *waURL = [NSURL URLWithString:kTurathWhatsAppURL];
    if (waURL) {
        [[UIApplication sharedApplication] openURL:waURL options:@{} completionHandler:nil];
    }
}

- (void)dismissAnimated {
    [UIView animateWithDuration:0.22
                          delay:0.0
                        options:UIViewAnimationOptionCurveEaseIn
                     animations:^{
        self.blurBackdrop.alpha = 0.0;
        self.dimOverlay.alpha = 0.0;
        self.cardView.alpha = 0.0;
        self.cardView.transform = CGAffineTransformMakeScale(0.92, 0.92);
    } completion:^(BOOL finished) {
        (void)finished;
        [self dismissViewControllerAnimated:NO completion:nil];
    }];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    (void)gestureRecognizer;
    return ![touch.view isDescendantOfView:self.cardView];
}

@end

// ============================================================================
// Loader & Lifecycle Hook (Pure UIKit / Foundation — No Jailbreak Required)
// ============================================================================

static BOOL gTurathHasPresented = NO;

static UIWindow *TurathFindKeyWindow(void) {
    UIApplication *app = [UIApplication sharedApplication];
    for (UIScene *scene in app.connectedScenes) {
        if (scene.activationState != UISceneActivationStateForegroundActive) {
            continue;
        }
        if ([scene isKindOfClass:[UIWindowScene class]]) {
            UIWindowScene *windowScene = (UIWindowScene *)scene;
            for (UIWindow *window in windowScene.windows) {
                if (window.isKeyWindow && !window.isHidden) {
                    return window;
                }
            }
            if (windowScene.windows.firstObject) {
                return windowScene.windows.firstObject;
            }
        }
    }
    for (UIScene *scene in app.connectedScenes) {
        if ([scene isKindOfClass:[UIWindowScene class]]) {
            UIWindowScene *windowScene = (UIWindowScene *)scene;
            if (windowScene.windows.firstObject) {
                return windowScene.windows.firstObject;
            }
        }
    }
    return nil;
}

static UIViewController *TurathTopViewController(UIViewController *root) {
    UIViewController *top = root;
    while (top.presentedViewController && !top.presentedViewController.isBeingDismissed) {
        top = top.presentedViewController;
    }
    return top;
}

static void TurathTryPresentWithRetries(NSInteger retriesRemaining) {
    if (gTurathHasPresented || retriesRemaining <= 0) {
        return;
    }

    UIWindow *window = TurathFindKeyWindow();
    UIViewController *root = window.rootViewController;

    if (!root || root.view.window == nil) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.8 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            TurathTryPresentWithRetries(retriesRemaining - 1);
        });
        return;
    }

    UIViewController *presenter = TurathTopViewController(root);
    if (!presenter || [presenter isKindOfClass:[TurathCreditsViewController class]]) {
        return;
    }

    gTurathHasPresented = YES;

    TurathCreditsViewController *popup = [[TurathCreditsViewController alloc] init];
    popup.modalPresentationStyle = UIModalPresentationOverFullScreen;
    popup.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
    [presenter presentViewController:popup animated:NO completion:nil];
}

__attribute__((constructor))
static void TurathCreditsInit(void) {
    @autoreleasepool {
        [[NSNotificationCenter defaultCenter]
            addObserverForName:UIApplicationDidBecomeActiveNotification
                        object:nil
                         queue:[NSOperationQueue mainQueue]
                    usingBlock:^(NSNotification *note) {
            (void)note;
            if (gTurathHasPresented) {
                return;
            }
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                TurathTryPresentWithRetries(6);
            });
        }];
    }
}
