import 'package:material_ui/material_ui.dart';

import 'package:yellow_flowers/core/personalization_service.dart';
import 'package:yellow_flowers/core/user_gender.dart';
import 'package:yellow_flowers/di/injector.dart';
import 'package:yellow_flowers/features/flowers/pages/flower_onboarding.dart';
import 'package:yellow_flowers/features/garden/pages/garden_page.dart';
import 'package:yellow_flowers/features/home/model/menu_item.dart';
import 'package:yellow_flowers/features/messages/pages/special_messages_page.dart';
import 'package:yellow_flowers/features/moments_gallery/pages/moments_gallery_page.dart';
import 'package:yellow_flowers/features/mandala/pages/mandala_gallery_page.dart';
import 'package:yellow_flowers/features/music/pages/music_page.dart';
import 'package:yellow_flowers/features/cycle/pages/cycle_music_page.dart';
import 'package:yellow_flowers/utils/base_model.dart';

class HomeBloc extends BaseModel {
  HomeBloc({required this.context});

  BuildContext context;

  List<MenuItem> get menuItems {
    final gender = sl<PersonalizationService>().getUserGender();
    return [
        MenuItem(
          title: 'Amarillas',
          icon: Icons.local_florist,
          destination: const FlowerOnboardingPage(),
          description: 'Un detalle con flores y un mensaje especial 💛',
        ),
        MenuItem(
          title: 'Mi Jardín',
          icon: Icons.yard_rounded,
          destination: const GardenPage(),
          description: 'Lee tu frase diaria y mira florecer tu jardín 🌱',
        ),
        MenuItem(
          title: 'Galería de Momentos',
          icon: Icons.photo_library,
          destination: const MomentsGalleryPage(),
          description: 'Tus recuerdos favoritos, en un solo lugar 🖼️',
        ),
        MenuItem(
          title: 'Mensajes Especiales',
          icon: Icons.message,
          destination: const SpecialMessagesPage(),
          description: 'Palabras que llegan al corazón ✍️',
        ),
        MenuItem(
          title: 'Tu Música',
          icon: Icons.headphones_rounded,
          destination: const MusicPage(),
          description: 'Canciones según tu estado de ánimo 🎵',
        ),
        MenuItem(
          title: 'Mandalas',
          icon: Icons.palette_rounded,
          destination: const MandalaGalleryPage(),
          description: 'Colorea mandalas y relaja tu mente 🎨',
        ),
        if (gender == UserGender.female)
        MenuItem(
          title: 'Mi Ciclo',
          icon: Icons.spa_rounded,
          destination: const CycleMusicPage(),
          description: 'Lleva el control de tu ciclo con amor 🌸',
        ),
      ];
  }

  void showMessage() {
    // Show a message to the user
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Mensaje'),
          content: const Text('¡Hola! Este es un mensaje de prueba.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }
}
