
import 'package:flutter/material.dart';

class AddProductScreen extends StatelessWidget {
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.primary,
      appBar: AppBar(
        title: const Text('Agregar Producto'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        // Style for consistency
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: const IconThemeData(
          color: Colors.white, // White back arrow
        ),
      ),
      body: SingleChildScrollView(
        // Wrap in SingleChildScrollView to prevent overflow
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              const Text(
                'Producto',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              // Search Bar
              TextField(
                style: const TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  hintText: 'buscar producto',
                  hintStyle: const TextStyle(color: Colors.black54),
                  prefixIcon: const Icon(Icons.search, color: Colors.black54),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Row for Reference and Unit Value
              _buildInputRow(
                leftTitle: 'Referencia',
                leftPlaceholder: 'referencia',
                leftIsEditable: false,
                rightTitle: 'Valor unidad',
                rightPlaceholder: 'valor unidad',
                rightIsEditable: false,
              ),
              const SizedBox(height: 16),
              // Row for CBM and Currency
              _buildInputRow(
                leftTitle: 'CBM',
                leftPlaceholder: 'CBM',
                leftIsEditable: true, // CBM is editable
                rightTitle: 'Divisa',
                rightPlaceholder: 'divisa',
                rightIsEditable: false, // Divisa is not editable
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget to build a row of two input fields with titles
  Widget _buildInputRow({
    required String leftTitle,
    required String leftPlaceholder,
    required bool leftIsEditable,
    required String rightTitle,
    required String rightPlaceholder,
    required bool rightIsEditable,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _buildTitledTextField(
            title: leftTitle,
            placeholder: leftPlaceholder,
            isEditable: leftIsEditable,
          ),
        ),
        const SizedBox(width: 16), // Spacing between fields
        Expanded(
          child: _buildTitledTextField(
            title: rightTitle,
            placeholder: rightPlaceholder,
            isEditable: rightIsEditable,
          ),
        ),
      ],
    );
  }

  // Helper widget for a text field with a title above it
  Widget _buildTitledTextField({
    required String title,
    required String placeholder,
    required bool isEditable,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          readOnly: !isEditable,
          style: TextStyle(
            color: isEditable ? Colors.black : Colors.black54,
          ),
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: const TextStyle(color: Colors.black54),
            filled: true,
            fillColor: isEditable ? Colors.white : const Color(0xFFEEEEEE),
            contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
