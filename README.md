# Paradise - Furniture Store SPA

A modern, responsive Single Page Application for Paradise furniture store in Almaty, Kazakhstan. Built with Flutter following clean architecture principles.

## Features

- 🎨 **Modern Design**: Clean, light design with high contrast and beautiful gradients
- 📱 **Fully Responsive**: Perfect layout on mobile, tablet, and desktop devices
- 🏗️ **Clean Architecture**: Organized codebase with separation of concerns
- 🎯 **Smooth Navigation**: Floating nav bar with smooth scrolling between sections
- 🖼️ **Image Gallery**: Interactive gallery with lightbox view
- 📞 **Contact Integration**: Clickable phone numbers and map links
- ⚡ **Performance**: Optimized images and efficient widget rendering

## Sections

1. **Hero Section** - Eye-catching landing with logo, slogan, and call-to-action buttons
2. **About Us** - Company story and values
3. **Product Categories** - 7 furniture categories with real product images
4. **Why Choose Paradise** - 4 key selling points with animated cards
5. **Gallery** - Beautiful showcase of furniture products
6. **Contact** - Phone, address, working hours, and social media links

## Project Structure

```
lib/
├── main.dart                          # Entry point
├── core/
│   ├── constants/
│   │   ├── app_colors.dart           # Color palette
│   │   ├── app_text_styles.dart      # Typography system
│   │   └── app_constants.dart        # Company info & dimensions
│   └── theme/
│       └── app_theme.dart            # Material theme config
├── data/
│   ├── models/
│   │   ├── product.dart              # Product model
│   │   └── product_category.dart     # Category model
│   └── repositories/
│       └── product_repository.dart   # Data management
└── presentation/
    ├── widgets/
    │   ├── responsive_layout.dart    # Responsive utilities
    │   ├── custom_button.dart        # Reusable buttons
    │   ├── product_card.dart         # Category cards
    │   ├── section_title.dart        # Section headers
    │   └── feature_card.dart         # Feature cards
    └── sections/
        ├── hero_section.dart         # Landing section
        ├── about_section.dart        # About Paradise
        ├── products_section.dart     # Categories grid
        ├── why_choose_section.dart   # Benefits
        ├── gallery_section.dart      # Image gallery
        └── contact_section.dart      # Contact info
```

## Getting Started

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- Dart SDK
- IDE (VS Code, Android Studio, or Cursor)

### Installation

1. **Clone the repository** (or navigate to the project directory)
   ```bash
   cd shop_paradise_kz
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   
   For web:
   ```bash
   flutter run -d chrome
   ```
   
   For desktop:
   ```bash
   flutter run -d windows  # or macos/linux
   ```
   
   For mobile (with emulator/device connected):
   ```bash
   flutter run
   ```

### Building for Production

**Web:**
```bash
flutter build web --release
```

**Desktop:**
```bash
flutter build windows --release  # or macos/linux
```

**Mobile:**
```bash
flutter build apk --release  # Android
flutter build ios --release  # iOS
```

## Configuration

### Company Information

All company details are centralized in `lib/core/constants/app_constants.dart`:

- Company name: Paradise
- Slogan: Quality Furniture for Every Home
- Phone: +7 (706) 610 91-17
- Address: Фариза Оңғарсынова көшесі, 68, Алматы, Казахстан
- Working hours: Пн-Пт: 9:00-19:00, Сб-Вс: 10:00-18:00

### Adding Product Images

Product images are located in `lib/assets/protacts/`:
- `chair/` - Chair models
- `table/` - Table models

To add new categories or products:
1. Add images to appropriate folder
2. Update `lib/data/repositories/product_repository.dart`
3. Update `pubspec.yaml` assets section

### Color Scheme

The color palette is defined in `lib/core/constants/app_colors.dart`:
- Primary: Elegant gold (#D4AF37)
- Secondary: Dark navy (#2C3E50)
- Accent: Warm orange (#FF6B35)
- Background: Light cream (#FAFAFA)

## Dependencies

- `url_launcher: ^6.3.1` - For phone and map links
- `google_fonts: ^6.2.1` - Beautiful typography (optional)

## Responsive Breakpoints

- Mobile: < 600px
- Tablet: 600px - 1024px
- Desktop: > 1024px

## Features in Detail

### Smooth Scrolling
The app uses `ScrollController` and `GlobalKey` for smooth navigation between sections. A floating navigation bar appears after scrolling past the hero section.

### Hover Effects
Desktop users experience rich hover effects on:
- Buttons
- Product cards
- Feature cards
- Gallery items

### Image Gallery
Click any gallery image to view it in fullscreen with a lightbox effect.

### Contact Links
- **Phone**: Tap to call directly on mobile devices
- **Address**: Opens Google Maps with the store location
- **Social Media**: Placeholder links for Facebook, Instagram, Telegram

## Best Practices

✅ Clean Architecture with separation of concerns  
✅ Reusable, composable widgets  
✅ Responsive design with adaptive layouts  
✅ Type-safe code with no warnings  
✅ Consistent naming conventions  
✅ Performance optimized  
✅ Production-ready code  

## Future Enhancements

- [ ] Add language toggle (Russian/Kazakh)
- [ ] Integrate real backend API
- [ ] Add product detail pages
- [ ] Implement shopping cart
- [ ] Add customer reviews section
- [ ] Integrate analytics
- [ ] Add loading states and error handling
- [ ] Implement image lazy loading
- [ ] Add animations and micro-interactions

## Support

For questions or issues, contact Paradise:
- Phone: +7 (706) 610 91-17
- Location: Фариза Оңғарсынова көшесі, 68, Алматы

---

**Paradise** - Quality Furniture for Every Home 🏠✨
