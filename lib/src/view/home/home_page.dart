import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:save_pass/src/controller/sqlite_password_controller.dart';
import 'package:save_pass/src/view/home/password_list_tile.dart';
import 'package:save_pass/src/view/home/search_text_field.dart';
import 'package:save_pass/ui/colors.dart';
import 'package:save_pass/ui/text_styles.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();

  Widget background() {
    return Column(
      children: [
        Container(color: AppColors.primary, height: 155),
        Expanded(child: Container(color: AppColors.black900)),
      ],
    );
  }

  Widget header(BuildContext context) {
    // Escuta as alterações no controller do provider
    final controller = context.watch<SQlitePasswordController>();
    log('Perfil salvo: ${controller.profile}');
    // Obtém o nome cadastrado ou exibe o padrão "Usuário"
    final String username =
        (controller.profile != null && controller.profile!.username.isNotEmpty)
            ? controller.profile!.username
            : 'Usuário';

    // Obtém as iniciais do nome ou exibe "AL" por padrão
    final String initials =
        username.length >= 2 ? username.substring(0, 2).toUpperCase() : 'US';

    return Row(
      children: [
        Expanded(
          // Tocar no avatar ou no nome também abre o perfil.
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () => Navigator.pushNamed(context, '/profile'),
            child: Row(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.black800,
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  width: 48,
                  height: 48,
                  child: Center(
                    child: Text(
                      initials,
                      style: AppTextStyle.headline6.copyWith(
                        color: AppColors.accent,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          text: 'Olá, ',
                          style: AppTextStyle.headline5,
                          children: [
                            TextSpan(
                                text: username, style: AppTextStyle.headline4),
                          ],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text('Sinta-se seguro aqui',
                          style: AppTextStyle.subtitle2),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        _headerButton(
          icon: Icons.person_outline,
          tooltip: 'Meu perfil',
          onPressed: () => Navigator.pushNamed(context, '/profile'),
        ),
        const SizedBox(width: 8),
        _headerButton(
          icon: Icons.add,
          tooltip: 'Nova senha',
          onPressed: () => Navigator.pushNamed(context, '/new_password'),
        ),
      ],
    );
  }

  Widget _headerButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.white),
        borderRadius: BorderRadius.circular(8),
      ),
      width: 48,
      height: 48,
      child: IconButton(
        tooltip: tooltip,
        icon: Icon(icon, color: AppColors.white),
        onPressed: onPressed,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          background(),
          Consumer<SQlitePasswordController>(
            builder: (context, SQlitePasswordController controller, _) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 48),
                    header(context),
                    const SizedBox(height: 24),
                    SearchTextField(
                      hintText: 'Qual senha você procura?',
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() {
                          controller.search(value);
                        });
                      },
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Suas senhas', style: AppTextStyle.headline5),
                        Text(
                          '${controller.passwords.length} senhas',
                          style: AppTextStyle.bodyText2.copyWith(
                            color: AppColors.gray500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: _searchController.text.isNotEmpty
                          ? ListView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: controller.filteredPasswords.length,
                              itemBuilder: (context, index) {
                                return PasswordListTile(
                                  passwordModel:
                                      controller.filteredPasswords[index],
                                );
                              },
                            )
                          : ListView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: controller.passwords.length,
                              itemBuilder: (context, index) {
                                return PasswordListTile(
                                  passwordModel: controller.passwords[index],
                                );
                              },
                            ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
