import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskdesign/gen/l10n/app_localizations.dart';

import 'package:taskdesign/providers/local_provider.dart';

import '../providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final themeProvider = Provider.of<ThemeProvider>(context);
    final localeProvider = Provider.of<LocaleProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Profile Section
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(l10n.userName),
              subtitle: Text(l10n.userEmail),
            ),
          ),
          const SizedBox(height: 20),

          // Theme Toggle
          ListTile(
            title: Text(l10n.theme),
            subtitle: Text(
              themeProvider.isDarkMode ? l10n.darkMode : l10n.lightMode,
            ),
            trailing: Switch(
              value: themeProvider.isDarkMode,
              onChanged: (value) {
                themeProvider.toggleTheme(value);
              },
            ),
          ),
          const Divider(),

          // Language Dropdown
          ListTile(
            title: Text(l10n.language),
            trailing: DropdownButton<Locale>(
              value: localeProvider.locale,
              onChanged: (Locale? newLocale) {
                if (newLocale != null) {
                  localeProvider.setLocale(newLocale);
                }
              },
              items: const [
                DropdownMenuItem(value: Locale('en'), child: Text('English')),
                DropdownMenuItem(value: Locale('ar'), child: Text('العربية')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
