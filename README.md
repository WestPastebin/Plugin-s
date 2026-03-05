# Raid Enhancer - Plugin de Raids para Minecraft Paper 1.21.x

## Descripción
Plugin de raids automáticos que genera oleadas de enemigos cerca de los jugadores con diferentes niveles de dificultad y recompensas épicas.

## Características
- **Sistema de raids automático**: Los raids aparecen cada cierto tiempo cerca de jugadores aleatorios
- **Cinco niveles de dificultad**: Fácil, Medio, Difícil, Infernal y Pesadilla
- **Raids Infernales**: Mobs con efectos de poción, multiplicador de vida x2 y recompensas x4
- **Raids Pesadilla**: ¡Mobs fantasma INVENCIBLES durante 24 segundos! + Spawner aleatorio de recompensa
- **Sistema de recompensas**: Items, experiencia y spawners al completar raids
- **Totalmente configurable**: Mobs, recompensas, intervalos, efectos, todo personalizable
- **Comandos de administración**: Control total sobre los raids

## Compilación

### Requisitos
- Java 21 o superior
- Maven 3.6+

### Pasos para compilar
1. Navega a la carpeta del plugin:
   ```bash
   cd RaidPlugin
   ```

2. Compila con Maven:
   ```bash
   mvn clean package
   ```

3. El archivo JAR se generará en `target/RaidPlugin-1.0.0.jar`

## Instalación
1. Copia el archivo JAR a la carpeta `plugins` de tu servidor Paper
2. Reinicia el servidor
3. El plugin generará un archivo `config.yml` en `plugins/RaidPlugin/`
4. Edita la configuración según tus preferencias
5. Usa `/re reload` para recargar la configuración

## Comandos

### Para Administradores
- `/re start [jugador]` - Inicia un raid manualmente
- `/re stop [jugador]` - Detiene un raid activo
- `/re reload` - Recarga la configuración
- Permiso: `raid.admin`
- **Alias**: `/raid` y `/raidenhancer` también funcionan

### Para Jugadores
- `/restats` - Ver estadísticas de tu raid actual
- Permiso: `raid.participate` (por defecto todos)
- **Alias**: `/raidstats` también funciona

## 🔥 Dificultades Especiales

### ⚠️ RAID INFERNAL
- **15-20 mobs** ultra difíciles (Wither Skeletons, Blazes, Ravagers, Evokers)
- **Mobs potenciados**: Fuerza II, Resistencia I, Velocidad I
- **Multiplicador de vida x2**: Los mobs tienen el doble de HP
- **Recompensas x4**: Diamantes, Esmeraldas, Netherite (8-20 diamantes, 4-8 chatarra de netherite)
- **1200 XP** al completar

### 💀 RAID PESADILLA
- **10-15 mobs FANTASMA** que son **INVENCIBLES durante 24 segundos**
- Los mobs tienen Invisibilidad, Brillo y Velocidad II
- Después de 24s se vuelven vulnerables (explosión visual + sonido)
- **Recompensas x6**: Items épicos + **1 SPAWNER ALEATORIO**
- Spawners posibles: Zombie, Skeleton, Spider, Creeper, Blaze, Iron Golem
- **2500 XP** al completar
- ¡La dificultad más extrema y gratificante!

### config.yml
```yaml
# Intervalo entre raids (en minutos)
raid-interval-min: 5    # Mínimo tiempo entre raids
raid-interval-max: 15   # Máximo tiempo entre raids

# Radio de spawn de mobs alrededor del jugador
spawn-radius: 20

# Probabilidades de cada dificultad (deben sumar 100)
difficulty-chances:
  easy: 40      # 40% de probabilidad
  medium: 30    # 30% de probabilidad
  hard: 20      # 20% de probabilidad
  inferno: 8    # 8% de probabilidad
  nightmare: 2  # 2% de probabilidad (¡MUY RARO!)

# Configuración por dificultad
raids:
  easy:
    name: "&aRaid Fácil"
    min-mobs: 3
    max-mobs: 5
    mobs:
      - ZOMBIE
      - SKELETON
      - SPIDER
    rewards:
      - IRON_INGOT:2-5      # De 2 a 5 lingotes de hierro
      - GOLD_NUGGET:3-7     # De 3 a 7 pepitas de oro
      - BREAD:1-3           # De 1 a 3 panes
    experience: 50
```

## Configuración
- `raid.admin` - Acceso a comandos de administración (por defecto: op)
- `raid.participate` - Permite participar en raids (por defecto: true)

## Personalización

### Añadir nuevos mobs
Puedes usar cualquier EntityType válido de Bukkit/Paper:
```yaml
mobs:
  - ZOMBIE
  - SKELETON
  - CREEPER
  - ENDERMAN
  - WITHER_SKELETON
  - BLAZE
  - etc...
```

### Añadir nuevas recompensas
Formato: `MATERIAL:cantidad_mínima-cantidad_máxima`
```yaml
rewards:
  - DIAMOND:1-3
  - EMERALD:2-5
  - NETHERITE_SCRAP:1-1
  - ENCHANTED_BOOK:1-1
```

### Crear nueva dificultad
Puedes añadir más niveles de dificultad editando el config.yml:
```yaml
raids:
  extreme:
    name: "&4&lRaid EXTREMO"
    min-mobs: 15
    max-mobs: 20
    mobs:
      - WITHER_SKELETON
      - BLAZE
      - ENDERMAN
    rewards:
      - NETHERITE_INGOT:1-2
      - DRAGON_HEAD:1-1
    experience: 500

difficulty-chances:
  easy: 40
  medium: 30
  hard: 20
  extreme: 10
```

## Cómo funciona

1. **Sistema automático**: Cada X minutos (configurable), el plugin selecciona jugadores online elegibles
2. **Spawn de raid**: Se genera un raid cerca del jugador con una dificultad aleatoria basada en probabilidades
3. **Combate**: El jugador debe eliminar todos los mobs del raid
4. **Recompensas**: Al completar el raid, el jugador recibe items y experiencia automáticamente

## Soporte y Contribuciones
- Para reportar bugs o sugerir mejoras, crea un issue
- Las contribuciones son bienvenidas mediante pull requests

## Licencia
Este plugin es de código abierto. Puedes modificarlo y distribuirlo libremente.

## Notas técnicas
- Compatible con Paper 1.21.x
- Los mobs de raid no desaparecen por distancia
- Los raids se cancelan automáticamente si el jugador desconecta
- Los drops normales de los mobs se cancelan (solo se dan recompensas al completar)
