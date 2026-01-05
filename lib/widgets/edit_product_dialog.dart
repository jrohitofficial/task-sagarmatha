import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../models/product.dart';

class EditProductDialog extends StatefulWidget {
  final Product product;

  const EditProductDialog({super.key, required this.product});

  @override
  State<EditProductDialog> createState() => _EditProductDialogState();
}

class _EditProductDialogState extends State<EditProductDialog> {
  late TextEditingController nameController;
  late TextEditingController departmentController;
  late TextEditingController subcategoryController;
  late TextEditingController supplierController;
  late TextEditingController rateController;
  late TextEditingController unitController;
  late TextEditingController currentStockController;
  late TextEditingController minStockController;
  late TextEditingController statusController;

  bool requiresIndividualTracking = false;
  Uint8List? imageBytes;
  String? imageName;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.product.name);
    departmentController = TextEditingController(text: widget.product.department);
    subcategoryController = TextEditingController(text: widget.product.subcategory);
    supplierController = TextEditingController(text: widget.product.supplier);
    rateController = TextEditingController(text: widget.product.rate.toString());
    unitController = TextEditingController(text: widget.product.unit);
    currentStockController = TextEditingController(
      text: widget.product.currentStock.toString(),
    );
    minStockController = TextEditingController(
      text: widget.product.minLevel.toString(),
    );
    statusController = TextEditingController(text: widget.product.status);
    requiresIndividualTracking = widget.product.requiresIndividualTracking;
  }

  @override
  void dispose() {
    nameController.dispose();
    departmentController.dispose();
    subcategoryController.dispose();
    supplierController.dispose();
    rateController.dispose();
    unitController.dispose();
    currentStockController.dispose();
    minStockController.dispose();
    statusController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
      withData: true,
    );

    if (result != null && result.files.isNotEmpty) {
      setState(() {
        imageBytes = result.files.first.bytes;
        imageName = result.files.first.name;
      });
    }
  }

  void _updateProduct() {
    final updatedProduct = widget.product.copyWith(
      name: nameController.text,
      department: departmentController.text,
      subcategory: subcategoryController.text,
      supplier: supplierController.text,
      rate: double.tryParse(rateController.text) ?? widget.product.rate,
      unit: unitController.text,
      currentStock: int.tryParse(currentStockController.text) ?? widget.product.currentStock,
      minLevel: int.tryParse(minStockController.text) ?? widget.product.minLevel,
      status: statusController.text,
      requiresIndividualTracking: requiresIndividualTracking,
      imagePath: imageName,
    );

    Navigator.of(context).pop(updatedProduct);
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 1024;
    final isTablet = MediaQuery.of(context).size.width > 768;
    
    final dialogWidth = isDesktop ? 700.0 : (isTablet ? 600.0 : MediaQuery.of(context).size.width * 0.9);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        width: dialogWidth,
        constraints: const BoxConstraints(maxHeight: 800),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.grey[200]!),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Edit Product',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),

            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTextField(
                      'Product Name',
                      nameController,
                      'e.g., Fine Dining Table Linens',
                    ),
                    const SizedBox(height: 20),

                    if (isDesktop || isTablet)
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              'Department',
                              departmentController,
                              'e.g., Restaurant',
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildTextField(
                              'Subcategory (Optional)',
                              subcategoryController,
                              'e.g., Furniture, Bedding',
                            ),
                          ),
                        ],
                      )
                    else ...[
                      _buildTextField(
                        'Department',
                        departmentController,
                        'e.g., Restaurant',
                      ),
                      const SizedBox(height: 20),
                      _buildTextField(
                        'Subcategory (Optional)',
                        subcategoryController,
                        'e.g., Furniture, Bedding',
                      ),
                    ],
                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          child: _buildTextField(
                            'Supplier',
                            supplierController,
                            'Select or add supplier',
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.add, size: 16),
                          label: const Text('New'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    if (isDesktop || isTablet)
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              'Rate (\$)',
                              rateController,
                              '0.00',
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildTextField(
                              'Unit',
                              unitController,
                              'e.g., set, piece, bottle',
                            ),
                          ),
                        ],
                      )
                    else ...[
                      _buildTextField(
                        'Rate (\$)',
                        rateController,
                        '0.00',
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 20),
                      _buildTextField(
                        'Unit',
                        unitController,
                        'e.g., set, piece, bottle',
                      ),
                    ],
                    const SizedBox(height: 20),

                    if (isDesktop || isTablet)
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              'Current Stock',
                              currentStockController,
                              '0',
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildTextField(
                              'Min Stock Level',
                              minStockController,
                              '0',
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      )
                    else ...[
                      _buildTextField(
                        'Current Stock',
                        currentStockController,
                        '0',
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 20),
                      _buildTextField(
                        'Min Stock Level',
                        minStockController,
                        '0',
                        keyboardType: TextInputType.number,
                      ),
                    ],
                    const SizedBox(height: 20),

                    _buildTextField(
                      'Status',
                      statusController,
                      'e.g., Active, Inactive',
                    ),
                    const SizedBox(height: 24),

                    const Text(
                      'Product Image',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        width: double.infinity,
                        height: 200,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey[300]!, width: 2),
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.grey[50],
                        ),
                        child: imageBytes != null
                            ? Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(6),
                                    child: Image.memory(
                                      imageBytes!,
                                      width: double.infinity,
                                      height: double.infinity,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.black54,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: IconButton(
                                        icon: const Icon(
                                          Icons.close,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            imageBytes = null;
                                            imageName = null;
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.cloud_upload_outlined,
                                    size: 48,
                                    color: Colors.grey[400],
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Click to upload image',
                                    style: TextStyle(
                                      color: Colors.grey[600],
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'PNG, JPG up to 5MB',
                                    style: TextStyle(
                                      color: Colors.grey[400],
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.yellow[50],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Checkbox(
                            value: requiresIndividualTracking,
                            onChanged: (value) {
                              setState(() {
                                requiresIndividualTracking = value ?? false;
                              });
                            },
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Requires Individual Tracking',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Check this for items like furniture or equipment that need unique asset IDs for insurance purposes',
                                  style: TextStyle(
                                    color: Colors.grey[700],
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.grey[200]!),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: _updateProduct,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                    ),
                    child: const Text('Update Product'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    String hint, {
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 14,
            ),
          ),
        ),
      ],
    );
  }
}
