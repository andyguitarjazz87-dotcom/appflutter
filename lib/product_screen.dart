
import 'dart:math';
import 'package:flutter/material.dart';
import 'screens/create_product_screen.dart'; // Corrected import path
import 'product_detail_screen.dart';

class ProductScreen extends StatefulWidget {
  final String clientName;

  const ProductScreen({super.key, required this.clientName});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  late final List<Map<String, String>> _allProducts;
  int _currentPage = 0;
  final int _itemsPerPage = 3;

  @override
  void initState() {
    super.initState();
    _allProducts = List.generate(30, (index) {
      return {
        'name': 'Producto ${index + 1}',
        'description':
            'Descripción detallada del producto ${index + 1}. Este texto simula los detalles que tendría un producto real.',
        'referencia': 'REF-00${index + 1}',
        'proveedor': 'Proveedor ${(index % 5) + 1}',
      };
    });
  }

  List<Map<String, String>> get _paginatedProducts {
    final startIndex = _currentPage * _itemsPerPage;
    final endIndex = min(startIndex + _itemsPerPage, _allProducts.length);
    return _allProducts.sublist(startIndex, endIndex);
  }

  int get _totalPages => (_allProducts.length / _itemsPerPage).ceil();

  void _goToPage(int page) {
    if (page >= 0 && page < _totalPages) {
      setState(() {
        _currentPage = page;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.primary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Align(
          alignment: Alignment.centerRight,
          child: Text(
            'Productos - ${widget.clientName}',
            style: const TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: TextField(
              style: const TextStyle(color: Colors.black),
              decoration: InputDecoration(
                hintText: 'Buscar producto',
                hintStyle: TextStyle(color: Colors.grey[600]),
                prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: _paginatedProducts.length,
              itemBuilder: (context, index) {
                final product = _paginatedProducts[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8.0),
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  clipBehavior: Clip.antiAlias,
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product['name']!,
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                product['description']!,
                                style: TextStyle(
                                    color: Colors.grey[700], fontSize: 14),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  const Text('Referencia: ',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black)),
                                  Text(product['referencia']!,
                                      style: const TextStyle(color: Colors.black)),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Text('Proveedor: ',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black)),
                                  Text(product['proveedor']!,
                                      style: const TextStyle(color: Colors.black)),
                                ],
                              ),
                              const SizedBox(height: 12),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ProductDetailScreen(
                                        productName: product['name']!,
                                      ),
                                    ),
                                  );
                                },
                                child: Text(
                                  'Ver detalles',
                                  style: TextStyle(
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: 100,
                        color: Colors.grey[200],
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.image_outlined,
                          color: Colors.grey[400],
                          size: 50,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          _buildPaginationControls(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CreateProductScreen(),
            ),
          );
        },
        backgroundColor: theme.colorScheme.secondary,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildPaginationControls() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
            onPressed:
                _currentPage > 0 ? () => _goToPage(_currentPage - 1) : null,
          ),
          Text(
            'Página ${_currentPage + 1} de $_totalPages',
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
            onPressed: _currentPage < _totalPages - 1
                ? () => _goToPage(_currentPage + 1)
                : null,
          ),
        ],
      ),
    );
  }
}
