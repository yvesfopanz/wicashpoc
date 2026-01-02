import 'package:wi_cash/core/models/src/country.dart';

export 'app_assets.dart';
export 'app_colors.dart';
export 'app_icons.dart';
export 'app_images.dart';
export 'app_paddings.dart';
export 'app_sizes.dart';
export 'app_strings.dart';
export 'app_text_styles.dart';

final List<Country> availableCountries = [
  Country(name: 'France', code: 'FR', flag: '🇫🇷'),
  Country(name: 'United States', code: 'US', flag: '🇺🇸'),
  Country(name: 'United Kingdom', code: 'GB', flag: '🇬🇧'),
  Country(name: 'Germany', code: 'DE', flag: '🇩🇪'),
  Country(name: 'Italy', code: 'IT', flag: '🇮🇹'),
  Country(name: 'Spain', code: 'ES', flag: '🇪🇸'),
  Country(name: 'Canada', code: 'CA', flag: '🇨🇦'),
  Country(name: 'Australia', code: 'AU', flag: '🇦🇺'),
  Country(name: 'Japan', code: 'JP', flag: '🇯🇵'),
  Country(name: 'South Korea', code: 'KR', flag: '🇰🇷'),
];
