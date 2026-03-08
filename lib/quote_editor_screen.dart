
import 'package:flutter/material.dart';
import 'add_product_screen.dart'; // Import the new screen

class QuoteEditorScreen extends StatelessWidget {
  final String quoteName;

  const QuoteEditorScreen({super.key, required this.quoteName});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Get the current date and format it as YYYY-MM-DD
    final String currentDate = DateTime.now().toIso8601String().substring(0, 10);

    return Scaffold(
      backgroundColor: theme.colorScheme.primary,
      appBar: AppBar(
        title: Text(quoteName), // The title is the name of the quote
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        // Ensure title and back arrow are white for consistency
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
      ),
      // Wrap the body in a SingleChildScrollView to prevent overflow
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // The main details card with new styling
              Card(
                color: Colors.white, // White background for the card
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 4, // Add a subtle shadow
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Column(
                    children: [
                      _buildDetailRow('Nombre:', quoteName, theme),
                      Divider(color: theme.colorScheme.primary, height: 1),
                      _buildDetailRow('Fecha:', currentDate, theme),
                      Divider(color: theme.colorScheme.primary, height: 1),
                      _buildDetailRow('Total de productos:', '0', theme),
                      Divider(color: theme.colorScheme.primary, height: 1),
                      _buildDetailRow('Total de proveedores:', '0', theme),
                      Divider(color: theme.colorScheme.primary, height: 1),
                      _buildDetailRow('Total cmb:', '0', theme),
                      Divider(color: theme.colorScheme.primary, height: 1),
                      _buildDetailRow('Precio total:', '\$0.00', theme),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              // "Añadir producto" button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Navigate to the Add Product Screen
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AddProductScreen()),
                    );
                  },
                  icon: const Icon(Icons.add_shopping_cart, size: 22),
                  label: const Text('Añadir producto'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: theme.colorScheme.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
               const SizedBox(height: 20), // Add some padding at the bottom
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget to build the detail rows consistently
  Widget _buildDetailRow(String label, String value, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.black, // Black text
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: Colors.black, // Black text
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
