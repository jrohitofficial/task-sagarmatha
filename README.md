# Resort Inventory Management System

A responsive Flutter web application for managing resort inventory with product tracking, filtering, and image upload capabilities.

## Features

- **Responsive Design**: Works seamlessly on desktop, tablet, and mobile browsers
- **Product Management**: View, edit, and track resort inventory items
- **Advanced Filtering**: Filter products by department, subcategory, status, and search
- **Image Upload**: Upload and preview product images in the edit dialog
- **Real-time Stock Tracking**: Monitor current stock levels and low stock alerts
- **Department Organization**: Organize products by different resort departments

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Web browser (Chrome, Firefox, Safari, or Edge)

### Installation

1. Navigate to the project directory:
```bash
cd C:\Users\bewit\Desktop\resort_inventory
```

2. Get dependencies:
```bash
flutter pub get
```

3. Run the application:
```bash
flutter run -d chrome
```

Or build for production:
```bash
flutter build web
```

## Project Structure

```
resort_inventory/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── models/
│   │   └── product.dart          # Product data model
│   ├── screens/
│   │   └── products_screen.dart  # Main products screen
│   ├── widgets/
│   │   └── edit_product_dialog.dart  # Edit product modal
│   └── data/
│       └── sample_data.dart      # Sample product data
├── web/
│   ├── index.html               # HTML template
│   └── manifest.json            # Web app manifest
└── pubspec.yaml                 # Dependencies

```

## Usage

### Viewing Products
- The main screen displays all products in a responsive table (desktop/tablet) or card list (mobile)
- Use the department tabs to filter by department
- Apply additional filters using the search box and dropdown filters

### Editing Products
1. Click the edit icon (pencil) on any product row
2. The edit dialog will open with current product details
3. Modify any fields as needed
4. Click the image upload area to select and preview a product image
5. Check "Requires Individual Tracking" for items needing asset IDs
6. Click "Update Product" to save changes

### Filtering Products
- **Search**: Type in the search box to filter by product name
- **Subcategory**: Select from dropdown to filter by subcategory
- **Status**: Choose "Low Stock" or "In Stock" to filter by stock status
- **Department**: Click department chips to filter by department

## Responsive Breakpoints

- **Desktop**: > 1024px (Full table view)
- **Tablet**: 768px - 1024px (Condensed table view)
- **Mobile**: < 768px (Card list view)

## Technologies Used

- **Flutter**: UI framework
- **Material Design 3**: Design system
- **file_picker**: File/image upload for web
- **intl**: Date formatting

## License

This project is open source and available under the MIT License.
