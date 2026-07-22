#import "WelcomeViewController.h"
#import <QuartzCore/QuartzCore.h>

@implementation WelcomeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    // 1. Set rounded corners and border
    self.signUpButton.layer.cornerRadius = 6.0f;
    self.signUpButton.layer.masksToBounds = YES;
    self.signUpButton.layer.borderColor = [UIColor colorWithRed:0.12 green:0.35 blue:0.60 alpha:1.0].CGColor;
    self.signUpButton.layer.borderWidth = 1.0f;

    // 2. Build the blue glossy gradient
    CAGradientLayer *gradient = [CAGradientLayer layer];
    gradient.frame = self.signUpButton.bounds;
    gradient.colors = @[
        (id)[UIColor colorWithRed:0.40 green:0.70 blue:0.95 alpha:1.0].CGColor, // Light blue (Top)
        (id)[UIColor colorWithRed:0.18 green:0.45 blue:0.75 alpha:1.0].CGColor  // Darker blue (Bottom)
    ];
    
    // 3. Add the gradient layer under the text
    [self.signUpButton.layer insertSublayer:gradient atIndex:0];
}

- (IBAction)signUpTapped:(id)sender {
    NSLog(@"Sign up pressed!");
}

- (IBAction)signInTapped:(id)sender {
    NSLog(@"Sign in pressed!");
}

@end
