
import 'dart:math';
import 'package:flutter/material.dart';
import 'create_quote_screen.dart'; // Import the new screen

// Dummy data model for a quote
class Quote {
  final String id;
  final String date;
  final double total;
  final bool isDraft;

  Quote({required this.id, required this.date, required this.total, this.isDraft = false});
}

class MyQuotesScreen extends StatefulWidget {
  final String clientName; // Accept clientName
  const MyQuotesScreen({super.key, required this.clientName});

  @override
  _MyQuotesScreenState createState() => _MyQuotesScreenState();
}

class _MyQuotesScreenState extends State<MyQuotesScreen> {
  // --- State Variables ---
  final _searchController = TextEditingController();

  // Full list of quotes (dummy data)
  final List<Quote> _allQuotes = List.generate(
    30, // Increased for pagination demo
    (index) => Quote(
      id: '#${202401 + index}',
      date: '2024-07-${(index % 30) + 1}',
      total: (index + 1) * 250.0,
      isDraft: (index % 5 == 0), // Some quotes are drafts
    ),
  );

  late List<Quote> _sourceList;
  late List<Quote> _filteredQuotes;
  bool _showDrafts = false;

  // Pagination state
  int _currentPage = 0;
  final int _itemsPerPage = 8;

  // --- Lifecycle & Methods ---
  @override
  void initState() {
    super.initState();
    _updateSourceList();
    _searchController.addListener(_filterQuotes);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _updateSourceList() {
    // This is the base list (either drafts or sent quotes)
    _sourceList = _showDrafts
        ? _allQuotes.where((q) => q.isDraft).toList()
        : _allQuotes.where((q) => !q.isDraft).toList();
    _filterQuotes(); // Apply current search to the new list
  }

  void _filterQuotes() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredQuotes = _sourceList.where((quote) {
        return quote.id.toLowerCase().contains(query) || quote.total.toString().contains(query);
      }).toList();
      _currentPage = 0; // Reset to the first page on a new filter
    });
  }

  void _toggleDrafts() {
    setState(() {
      _showDrafts = !_showDrafts;
      _searchController.clear();
      _updateSourceList();
    });
  }

  // --- Widgets ---

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Paginated list calculation
    final int totalItems = _filteredQuotes.length;
    final int totalPages = (totalItems / _itemsPerPage).ceil();
    final int startIndex = _currentPage * _itemsPerPage;
    final int endIndex = min(startIndex + _itemsPerPage, totalItems);
    final List<Quote> currentPageQuotes = totalPages > 0 ? _filteredQuotes.sublist(startIndex, endIndex) : [];

    return Scaffold(
      backgroundColor: theme.colorScheme.primary,
      appBar: AppBar(
        title: const Text('Mis Cotizaciones'),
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
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: TextField(
              controller: _searchController,
              style: const TextStyle(color: Colors.black),
              decoration: InputDecoration(
                hintText: 'Buscar por # de cotización o total...',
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
          ),

          // Action Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Create Quote Button
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        // Pass clientName to the create quote screen
                        builder: (context) => CreateQuoteScreen(clientName: widget.clientName),
                      ),
                    );
                  },
                  icon: const Icon(Icons.add, size: 20),
                  label: const Text('Crear Cotización'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: theme.colorScheme.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
                // Toggle Drafts Button
                TextButton.icon(
                  onPressed: _toggleDrafts,
                  icon: Icon(_showDrafts ? Icons.arrow_upward : Icons.inventory_2_outlined, color: Colors.white, size: 20),
                  label: Text(
                    _showDrafts ? 'Ver Enviadas' : 'Ver Borradores',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ],
            ),
          ),

          // Quotes List
          Expanded(
            child: currentPageQuotes.isEmpty
                ? Center(
                    child: Text(
                      _showDrafts ? 'No hay borradores' : 'No hay cotizaciones enviadas',
                      style: const TextStyle(color: Colors.white70, fontSize: 18),
                    ),
                  )
                : ListView.builder(
                    itemCount: currentPageQuotes.length,
                    itemBuilder: (context, index) {
                      final quote = currentPageQuotes[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        color: Colors.white.withOpacity(0.15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        child: ListTile(
                          title: Text('Cotización ${quote.id}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          subtitle: Text('Fecha: ${quote.date} | Total: \$${quote.total.toStringAsFixed(2)}', style: TextStyle(color: Colors.white.withOpacity(0.8))),
                          trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
                          onTap: () {},
                        ),
                      );
                    },
                  ),
          ),

          // Pagination Controls
          if (totalPages > 1)
            _buildPaginationControls(totalPages),
        ],
      ),
    );
  }

  Widget _buildPaginationControls(int totalPages) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
            onPressed: _currentPage > 0 ? () => setState(() => _currentPage--) : null,
            tooltip: 'Anterior',
          ),
          Text(
            'Página ${_currentPage + 1} de $totalPages',
            style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
            onPressed: _currentPage < totalPages - 1 ? () => setState(() => _currentPage++) : null,
            tooltip: 'Siguiente',
          ),
        ],
      ),
    );
  }
}
