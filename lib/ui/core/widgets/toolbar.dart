import 'package:flutter/material.dart';

class Toolbar extends StatelessWidget implements PreferredSizeWidget {

   final String title;
   final bool showSearch;
   final String searchHintText;
   final TextEditingController searchController;
   final Function(String) onSearchTextChanged;
   final Function(bool) onSearchToggle;
  
  const Toolbar({
    super.key,
    required this.title, 
    required this.showSearch,
    required this.searchHintText,
    required this.searchController,
    required this.onSearchTextChanged, 
    required this.onSearchToggle,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: showSearch ? _buildSearchField() : Text(title),
      centerTitle: true,
      actions: [ _buildToolbarActions() ],
    );
  }

  Widget _buildToolbarActions() {
    IconData icon = showSearch ? (Icons.close) : (Icons.search);
    return IconButton(icon: Icon(icon), onPressed: () {
      if (searchController.text.isNotEmpty) {
        searchController.clear();
        onSearchTextChanged('');
      } else {
        onSearchToggle(!showSearch);
      }
    });
  }

  Widget _buildSearchField() {
    return TextField(
      controller: searchController,
      autofocus: true,
      showCursor: true,
      decoration: InputDecoration(
        hintText: searchHintText,
        border: InputBorder.none,
      ),
      onChanged: onSearchTextChanged,
    );
  }
  
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

}