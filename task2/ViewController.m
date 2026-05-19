#import "ViewController.h"
#import "L6CityCatalog.h"

@interface ViewController () <UITextFieldDelegate>

@property (nonatomic, strong) UITextField *cityField;
@property (nonatomic, strong) UIButton *refreshButton;
@property (nonatomic, strong) UILabel *temperatureLabel;
@property (nonatomic, strong) UILabel *countryLabel;
@property (nonatomic, strong) UIImageView *coatImageView;
@property (nonatomic, strong) UIStackView *rootStack;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor systemBackgroundColor];
    self.title = NSLocalizedString(@"screen_title", nil);
    [self buildUI];
}

- (void)buildUI {
    UILabel *hint = [[UILabel alloc] init];
    hint.translatesAutoresizingMaskIntoConstraints = NO;
    hint.numberOfLines = 0;
    hint.textAlignment = NSTextAlignmentCenter;
    hint.font = [UIFont preferredFontForTextStyle:UIFontTextStyleFootnote];
    hint.text = NSLocalizedString(@"cities_hint", nil);

    self.cityField = [[UITextField alloc] init];
    self.cityField.translatesAutoresizingMaskIntoConstraints = NO;
    self.cityField.borderStyle = UITextBorderStyleRoundedRect;
    self.cityField.placeholder = NSLocalizedString(@"city_placeholder", nil);
    self.cityField.autocapitalizationType = UITextAutocapitalizationTypeNone;
    self.cityField.autocorrectionType = UITextAutocorrectionTypeNo;
    self.cityField.returnKeyType = UIReturnKeyDone;
    self.cityField.delegate = self;

    self.refreshButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.refreshButton.translatesAutoresizingMaskIntoConstraints = NO;
    [self.refreshButton setTitle:NSLocalizedString(@"refresh", nil) forState:UIControlStateNormal];
    self.refreshButton.titleLabel.font = [UIFont preferredFontForTextStyle:UIFontTextStyleHeadline];
    [self.refreshButton addTarget:self action:@selector(refreshTapped:) forControlEvents:UIControlEventTouchUpInside];

    self.temperatureLabel = [[UILabel alloc] init];
    self.temperatureLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.temperatureLabel.numberOfLines = 0;
    self.temperatureLabel.textAlignment = NSTextAlignmentCenter;
    self.temperatureLabel.font = [UIFont monospacedDigitSystemFontOfSize:24 weight:UIFontWeightSemibold];
    self.temperatureLabel.text = NSLocalizedString(@"temperature_empty", nil);

    self.countryLabel = [[UILabel alloc] init];
    self.countryLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.countryLabel.numberOfLines = 0;
    self.countryLabel.textAlignment = NSTextAlignmentCenter;
    self.countryLabel.font = [UIFont preferredFontForTextStyle:UIFontTextStyleTitle3];
    self.countryLabel.text = NSLocalizedString(@"country_empty", nil);

    self.coatImageView = [[UIImageView alloc] init];
    self.coatImageView.translatesAutoresizingMaskIntoConstraints = NO;
    self.coatImageView.contentMode = UIViewContentModeScaleAspectFit;
    self.coatImageView.backgroundColor = [UIColor secondarySystemBackgroundColor];
    self.coatImageView.layer.cornerRadius = 12;
    self.coatImageView.clipsToBounds = YES;
    self.coatImageView.accessibilityIdentifier = @"coatImageView";

    UIStackView *formStack = [[UIStackView alloc] initWithArrangedSubviews:@[ hint, self.cityField, self.refreshButton ]];
    formStack.axis = UILayoutConstraintAxisVertical;
    formStack.spacing = 12;
    formStack.translatesAutoresizingMaskIntoConstraints = NO;

    UIStackView *infoStack = [[UIStackView alloc] initWithArrangedSubviews:@[ self.temperatureLabel, self.countryLabel, self.coatImageView ]];
    infoStack.axis = UILayoutConstraintAxisVertical;
    infoStack.spacing = 16;
    infoStack.translatesAutoresizingMaskIntoConstraints = NO;

    self.rootStack = [[UIStackView alloc] initWithArrangedSubviews:@[ formStack, infoStack ]];
    self.rootStack.axis = UILayoutConstraintAxisVertical;
    self.rootStack.spacing = 24;
    self.rootStack.translatesAutoresizingMaskIntoConstraints = NO;

    [self.view addSubview:self.rootStack];

    UILayoutGuide *g = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [self.rootStack.leadingAnchor constraintEqualToAnchor:g.leadingAnchor constant:16],
        [self.rootStack.trailingAnchor constraintEqualToAnchor:g.trailingAnchor constant:-16],
        [self.rootStack.topAnchor constraintEqualToAnchor:g.topAnchor constant:16],
        [self.coatImageView.heightAnchor constraintEqualToConstant:200],
    ]];
}

- (void)refreshTapped:(UIButton *)sender {
    [self.cityField resignFirstResponder];
    NSString *key = [L6CityCatalog normalizeKeyFromUserInput:self.cityField.text];
    NSDictionary *record = [L6CityCatalog recordForKey:key];
    if (record == nil) {
        self.temperatureLabel.text = NSLocalizedString(@"unknown_city", nil);
        self.temperatureLabel.textColor = [UIColor secondaryLabelColor];
        self.countryLabel.text = NSLocalizedString(@"country_empty", nil);
        self.coatImageView.image = nil;
        return;
    }

    NSInteger temp = [(NSNumber *)record[@"temp"] integerValue];
    NSString *countryKey = (NSString *)record[@"countryKey"];
    NSString *coatName = (NSString *)record[@"coat"];

    NSString *fmt = NSLocalizedString(@"temperature_format", nil);
    NSString *tempText = [NSString stringWithFormat:fmt, (long)temp];
    self.temperatureLabel.text = tempText;
    self.temperatureLabel.textColor = [L6CityCatalog indicatorColorForTemperatureCelsius:temp];

    self.countryLabel.text = NSLocalizedString(countryKey, nil);

    UIImage *img = [UIImage imageNamed:coatName];
    self.coatImageView.image = img;
    if (img == nil) {
        self.coatImageView.backgroundColor = [UIColor tertiarySystemFillColor];
    }
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    [textField resignFirstResponder];
    return YES;
}

@end
