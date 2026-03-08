
import 'package:flutter/material.dart';
import 'quote_editor_screen.dart'; // Import the new editor screen

class CreateQuoteScreen extends StatefulWidget {
  final String clientName;

  const CreateQuoteScreen({super.key, required this.clientName});

  @override
  _CreateQuoteScreenState createState() => _CreateQuoteScreenState();
}

class _CreateQuoteScreenState extends State<CreateQuoteScreen> {
  final _quoteNameController = TextEditingController();

  @override
  void dispose() {
    _quoteNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.primary,
      appBar: AppBar(
        title: const Text('Crear Cotización'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        // Set the color for the title and icons in the AppBar
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: const IconThemeData(
          color: Colors.white, // This sets the color for the back arrow
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Client Name Display
            Center(
              child: Text(
                widget.clientName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 40),

            // Quote Name Label
            const Text(
              'Nombre',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),

            // Quote Name Input Field
            TextField(
              controller: _quoteNameController,
              style: const TextStyle(color: Colors.black),
              decoration: InputDecoration(
                hintText: 'Nombre de la cotización',
                hintStyle: const TextStyle(color: Colors.black54),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
              onSubmitted: (_) => _saveAndNavigate(), // Allow saving with the enter key
            ),
            const Spacer(), // Pushes the button to the bottom

            // Save Button
            SizedBox(
              width: double.infinity, // Make button take full width
              child: ElevatedButton(
                onPressed: _saveAndNavigate, // Call the navigation method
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
                child: const Text('Guardar'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _saveAndNavigate() {
    final quoteName = _quoteNameController.text.trim();
    if (quoteName.isNotEmpty) {
      // Navigate to the new editor screen, replacing the current screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => QuoteEditorScreen(quoteName: quoteName),
        ),
      );
    } else {
      // Show an error if name is empty
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, asigna un nombre a la cotización.'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }
}
