import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/product.dart';
import '../widgets/edit_product_dialog.dart';
import '../data/sample_data.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  List<Product> products = SampleData.products;
  List<Product> filteredProducts = [];
  
  String searchQuery = '';
  String selectedSubcategory = 'All';
  String selectedStatus = 'All';
  String selectedDepartment = 'All';

  @override
  void initState() {
    super.initState();
    filteredProducts = products;
  }

  void _filterProducts() {
    setState(() {
      filteredProducts = products.where((product) {
        bool matchesSearch = searchQuery.isEmpty ||
            product.name.toLowerCase().contains(searchQuery.toLowerCase());
        bool matchesSubcategory =
            selectedSubcategory == 'All' || product.subcategory == selectedSubcategory;
        bool matchesStatus = selectedStatus == 'All' ||
            (selectedStatus == 'Low Stock' && product.isLowStock) ||
            (selectedStatus == 'In Stock' && !product.isLowStock);
        bool matchesDepartment =
            selectedDepartment == 'All' || product.department == selectedDepartment;

        return matchesSearch &&
            matchesSubcategory &&
            matchesStatus &&
            matchesDepartment;
      }).toList();
    });
  }

  void _editProduct(Product product) async {
    final result = await showDialog<Product>(
      context: context,
      builder: (context) => EditProductDialog(product: product),
    );

    if (result != null) {
      setState(() {
        final index = products.indexWhere((p) => p.id == result.id);
        if (index != -1) {
          products[index] = result;
          _filterProducts();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 1024;
    final isTablet = MediaQuery.of(context).size.width > 768 &&
        MediaQuery.of(context).size.width <= 1024;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 64,
        titleSpacing: isDesktop ? 32 : (isTablet ? 24 : 16),
        title: const Text(
          'Resort Inventory Management',
          style: TextStyle(color: Colors.black87, fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: isDesktop ? 32 : (isTablet ? 24 : 16)),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildTab('Dashboard', false),
                  _buildTab('Products & Stock', true),
                  _buildTab('Suppliers', false),
                  _buildTab('Asset Tracking', false),
                ],
              ),
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isDesktop ? 32.0 : (isTablet ? 24.0 : 16.0),
                  vertical: isDesktop ? 24.0 : 16.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Products & Stock Management',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Manage inventory, track stock levels, and restock items',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (isDesktop || isTablet)
                          ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.add, size: 18),
                            label: const Text('Add Product'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                            ),
                          ),
                      ],
                    ),
                    
                    const SizedBox(height: 24),
                    
                    _buildFiltersSection(isDesktop, isTablet),
                    
                    const SizedBox(height: 24),
                    
                    _buildDepartmentTabs(),
                    
                    const SizedBox(height: 20),
                    
                    _buildProductsTable(isDesktop, isTablet),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: (!isDesktop && !isTablet)
          ? FloatingActionButton(
              onPressed: () {},
              backgroundColor: Colors.blue,
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  Widget _buildTab(String title, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isActive ? Colors.blue : Colors.transparent,
            width: 2,
          ),
        ),
      ),
      child: Row(
        children: [
          Icon(
            _getIconForTab(title),
            size: 18,
            color: isActive ? Colors.blue : Colors.grey,
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              color: isActive ? Colors.blue : Colors.grey[700],
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForTab(String title) {
    switch (title) {
      case 'Dashboard':
        return Icons.dashboard;
      case 'Products & Stock':
        return Icons.inventory_2;
      case 'Suppliers':
        return Icons.people;
      case 'Asset Tracking':
        return Icons.track_changes;
      default:
        return Icons.circle;
    }
  }

  Widget _buildFiltersSection(bool isDesktop, bool isTablet) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isDesktop ? 24 : (isTablet ? 20 : 16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Product Search',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black87),
          ),
          const SizedBox(height: 8),
          TextField(
            onChanged: (value) {
              searchQuery = value;
              _filterProducts();
            },
            decoration: InputDecoration(
              hintText: 'Search by product name...',
              hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
              prefixIcon: Icon(Icons.search, size: 20, color: Colors.grey[400]),
              filled: true,
              fillColor: Colors.grey[50],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey[200]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey[200]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.blue, width: 1),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
            ),
          ),
          
          const SizedBox(height: 20),
          
          const Text(
            'Subcategory',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black87),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: ['All', 'Furniture', 'Bedding', 'Equipment', 'Beverages'].map((category) {
              final isSelected = selectedSubcategory == category;
              return InkWell(
                onTap: () {
                  setState(() {
                    selectedSubcategory = category;
                    _filterProducts();
                  });
                },
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFF9C27B0) : Colors.grey[100],
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected ? const Color(0xFF9C27B0) : Colors.grey[300]!,
                      width: 1,
                    ),
                  ),
                  child: Text(
                    category,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontSize: 13,
                      fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          
          const SizedBox(height: 20),
          
          SizedBox(
            width: isDesktop ? 250 : double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Status',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black87),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedStatus,
                      isExpanded: true,
                      icon: Icon(Icons.arrow_drop_down, color: Colors.grey[600]),
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 14,
                      ),
                      items: ['All', 'In Stock', 'Low Stock'].map((item) {
                        return DropdownMenuItem(
                          value: item,
                          child: Text(item),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedStatus = value!;
                          _filterProducts();
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }



  Widget _buildDepartmentTabs() {
    final departments = [
      'All',
      'Restaurant Guest Area',
      'Bar',
      'Kitchen',
      'Staff Areas',
      'Dome',
      'Wellness Spa Treatment',
      'Spa Yoga',
      'Wellness Ayurvedic Doctor',
      'Wellness Steam Room',
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: departments.map((dept) {
          final isSelected = selectedDepartment == dept;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(dept),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  selectedDepartment = dept;
                  _filterProducts();
                });
              },
              backgroundColor: Colors.white,
              selectedColor: const Color(0xFF2196F3),
              side: BorderSide(color: Colors.grey[300]!),
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              elevation: 0,
              pressElevation: 0,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildProductsTable(bool isDesktop, bool isTablet) {
    if (!isDesktop && !isTablet) {
      return _buildMobileProductList();
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: MediaQuery.of(context).size.width - (isDesktop ? 64 : (isTablet ? 48 : 32))),
          child: DataTable(
            headingRowColor: MaterialStateProperty.all(Colors.grey[50]),
            columnSpacing: isDesktop ? 24 : 16,
            horizontalMargin: isDesktop ? 24 : 16,
            dataRowMinHeight: 60,
            dataRowMaxHeight: 80,
            columns: const [
              DataColumn(label: Text('Department')),
            DataColumn(label: Text('Subcategory')),
            DataColumn(label: Text('Supplier')),
            DataColumn(label: Text('Current Stock')),
            DataColumn(label: Text('Min Level')),
            DataColumn(label: Text('Rate')),
            DataColumn(label: Text('Status')),
            DataColumn(label: Text('Last Restocked')),
            DataColumn(label: Text('Actions')),
          ],
          rows: filteredProducts.map((product) {
            return DataRow(
              cells: [
                DataCell(Text(product.department)),
                DataCell(Text(product.subcategory)),
                DataCell(Text(product.supplier)),
                DataCell(
                  Row(
                    children: [
                      Text(
                        '${product.currentStock} ${product.unit}',
                        style: TextStyle(
                          color: product.isLowStock ? Colors.red : Colors.black,
                          fontWeight: product.isLowStock
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                      if (product.isLowStock)
                        const Padding(
                          padding: EdgeInsets.only(left: 4),
                          child: Icon(Icons.warning, color: Colors.red, size: 16),
                        ),
                    ],
                  ),
                ),
                DataCell(Text('${product.minLevel} ${product.unit}')),
                DataCell(Text('\$${product.rate.toStringAsFixed(2)}')),
                DataCell(
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: product.isLowStock
                          ? Colors.red.withOpacity(0.1)
                          : Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      product.isLowStock ? 'Low Stock' : 'In Stock',
                      style: TextStyle(
                        color: product.isLowStock ? Colors.red : Colors.green,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                DataCell(Text(DateFormat('yyyy-MM-dd').format(product.lastRestocked))),
                DataCell(
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, size: 18),
                        onPressed: () => _editProduct(product),
                        tooltip: 'Edit',
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.add_shopping_cart, size: 16),
                        label: const Text('Restock'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildMobileProductList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: filteredProducts.length,
      itemBuilder: (context, index) {
        final product = filteredProducts[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        product.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: product.isLowStock
                            ? Colors.red.withOpacity(0.1)
                            : Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        product.isLowStock ? 'Low Stock' : 'In Stock',
                        style: TextStyle(
                          color: product.isLowStock ? Colors.red : Colors.green,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildMobileRow('Department', product.department),
                _buildMobileRow('Supplier', product.supplier),
                _buildMobileRow(
                  'Stock',
                  '${product.currentStock}/${product.minLevel} ${product.unit}',
                ),
                _buildMobileRow('Rate', '\$${product.rate.toStringAsFixed(2)}'),
                _buildMobileRow(
                  'Last Restocked',
                  DateFormat('yyyy-MM-dd').format(product.lastRestocked),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _editProduct(product),
                        icon: const Icon(Icons.edit, size: 16),
                        label: const Text('Edit'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.add_shopping_cart, size: 16),
                        label: const Text('Restock'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMobileRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
