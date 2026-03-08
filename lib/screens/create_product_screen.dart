
import 'package:flutter/material.dart';

class CreateProductScreen extends StatefulWidget {
  const CreateProductScreen({super.key});

  @override
  State<CreateProductScreen> createState() => _CreateProductScreenState();
}

class _CreateProductScreenState extends State<CreateProductScreen> {
  String? _selectedCurrency;
  final List<String> _currencies = ['RMB', 'USD'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Estilo de decoración para los inputs
    InputDecoration inputDecoration(String hintText, {Widget? prefixIcon}) {
      return InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey[400]),
        filled: true,
        fillColor: Colors.white,
        prefixIcon: prefixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      );
    }
    
    const TextStyle labelStyle = TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500);

    return Scaffold(
      backgroundColor: theme.primaryColor,
      appBar: AppBar(
        title: const Text('Crear Producto'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            // --- Campo Nombre ---
            const Text('Nombre', style: labelStyle),
            const SizedBox(height: 8),
            TextFormField(
              style: const TextStyle(color: Colors.black),
              decoration: inputDecoration('ex: zapatos'),
            ),
            const SizedBox(height: 24),

            // --- Fila para Referencia y Precio ---
            Row(
              children: [
                // --- Campo Referencia (50%) ---
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Referencia', style: labelStyle),
                      const SizedBox(height: 8),
                      TextFormField(
                        style: const TextStyle(color: Colors.black),
                        decoration: inputDecoration('ex: 200'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),

                // --- Campo Precio/Unidad (50%) ---
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Precio/Unidad', style: labelStyle),
                      const SizedBox(height: 8),
                      TextFormField(
                        style: const TextStyle(color: Colors.black),
                        decoration: inputDecoration('ex: 100'),
                        keyboardType: TextInputType.number,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // --- Fila para CBM y Divisa ---
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- Campo CBM (50%) ---
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('CBM', style: labelStyle),
                      const SizedBox(height: 8),
                      TextFormField(
                        style: const TextStyle(color: Colors.black),
                        decoration: inputDecoration('ex: 20200'),
                        keyboardType: TextInputType.number,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),

                // --- Campo Divisa (50%) ---
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('DIVISA', style: labelStyle),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: _selectedCurrency,
                        items: _currencies.map((String currency) {
                          return DropdownMenuItem<String>(
                            value: currency,
                            child: Text(currency, style: const TextStyle(color: Colors.black)),
                          );
                        }).toList(),
                        onChanged: (newValue) {
                          setState(() {
                            _selectedCurrency = newValue;
                          });
                        },
                        decoration: inputDecoration(''),
                        dropdownColor: Colors.white,
                        style: const TextStyle(color: Colors.black),
                        iconEnabledColor: Colors.black,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // --- Buscador de Proveedor ---
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Proveedor', style: labelStyle),
                      const SizedBox(height: 8),
                      TextFormField(
                        style: const TextStyle(color: Colors.black),
                        decoration: inputDecoration('buscar proveedor', prefixIcon: Icon(Icons.search, color: Colors.grey[600])),
                      ),
                    ],
                  ),
                ),
                const Spacer(), // Ocupa el 50% restante
              ],
            ),
            const SizedBox(height: 24),

            // --- Campo Descripción ---
            const Text('Descripción', style: labelStyle),
            const SizedBox(height: 8),
            TextFormField(
              style: const TextStyle(color: Colors.black),
              maxLines: 4,
              decoration: inputDecoration('describe el producto'),
            ),
            const SizedBox(height: 24),

            // --- Sección de Imagen ---
            const Text('Imagen', style: labelStyle),
            const SizedBox(height: 8),
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
              ),
              child: Center(
                child: Icon(Icons.image_outlined, color: Colors.white.withOpacity(0.5), size: 60),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.upload_file_outlined),
                label: const Text('Subir Imagen'),
                style: ElevatedButton.styleFrom(
                  foregroundColor: theme.primaryColor, // Color del texto y el icono
                  backgroundColor: Colors.white, // Color de fondo
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
