# Dungeon Crawler 3D - Prototipo Multijugador

Un prototipo de juego dungeon crawler en 3D para Godot 4.2+ con soporte para hasta 8 jugadores en modo online o LAN.

## Características

- **Multijugador**: Soporta hasta 8 jugadores usando ENet
- **Movimiento en primera persona**: WASD para mover, espacio para saltar, mouse para mirar
- **Sincronización de posición**: Los jugadores ven el movimiento de otros en tiempo real
- **Menú principal**: Crear partida (host) o unirse a una existente
- **Escenario básico**: Mazmorra simple con suelo y paredes

## Requisitos

- Godot 4.2 o superior
- Conexión de red local o internet para multijugador online

## Instalación

1. Copia la carpeta `dungeon_crawler` completa a tu computadora
2. Abre Godot y selecciona "Importar" → "Buscar" → selecciona `project.godot`
3. El proyecto se importará automáticamente

## Cómo jugar

### Como Host (Crear partida):
1. Ejecuta el proyecto
2. Haz clic en "Crear Partida (Host)"
3. Espera a que cargue el mundo
4. Otros jugadores pueden unirse usando tu IP

### Como Cliente (Unirse):
1. Ejecuta el proyecto
2. Ingresa la IP del host en el campo de texto
3. Haz clic en "Unirse a Partida"
4. Espera a que cargue el mundo

### Controles:
- **W, A, S, D**: Moverse
- **Espacio**: Saltar
- **Mouse**: Mirar alrededor
- **ESC**: Liberar/capturar el mouse

## Probar en local (mismo computador)

1. Ejecuta el proyecto una vez y crea una partida (Host)
2. Ejecuta el proyecto otra vez (segunda instancia)
3. En la segunda instancia, usa la IP `127.0.0.1` y únete
4. ¡Ahora tienes dos jugadores en el mismo mundo!

## Estructura del proyecto

```
dungeon_crawler/
├── project.godot              # Configuración del proyecto
├── scenes/
│   ├── main_menu.tscn         # Menú principal
│   ├── game_world.tscn        # Escena del mundo del juego
│   └── player.tscn            # Escena del jugador
└── scripts/
    ├── network_manager.gd     # Gestión de red (autoload)
    ├── main_menu.gd           # Lógica del menú
    ├── game_manager.gd        # Gestión del mundo y spawns
    └── player_controller.gd   # Control del jugador
```

## Próximos pasos para expandir

Para convertir esto en un juego completo tipo Barony, puedes agregar:

1. **Generación procedural de mazmorras**: Crear niveles aleatorios
2. **Sistema de combate**: Ataques, armas, enemigos con IA
3. **Inventario y equipamiento**: Items, armaduras, pociones
4. **Clases de personajes**: Guerrero, mago, ladrón, etc.
5. **Chat de texto**: Comunicación entre jugadores
6. **Sonido y música**: Efectos de sonido y banda sonora
7. **Interfaz mejorada**: Barras de vida, minimapa, quests

## Licencia

Este código es de uso libre para fines educativos y personales.
