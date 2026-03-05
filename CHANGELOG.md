# Changelog - Raid Enhancer

## [v2.0.0] - Actualización Mayor "Infernal Update"

### 🆕 Nuevas Características

#### Comandos Actualizados
- ✨ **Nuevo prefix**: `/re` (Raid Enhancer) reemplaza a `/raid`
- ✅ Alias compatibles: `/raid` y `/raidenhancer` siguen funcionando
- ✅ `/restats` reemplaza a `/raidstats` (con alias compatible)

#### Nuevas Dificultades Épicas

**🔥 RAID INFERNAL** - Dificultad extrema con mobs potenciados
- 15-20 mobs de élite (Wither Skeletons, Blazes, Piglin Brutes, Ravagers, Evokers, Vex)
- Efectos de poción: Fuerza II, Resistencia I, Velocidad I
- Multiplicador de vida x2 (mobs con doble HP)
- Recompensas x4:
  - 8-20 Diamantes
  - 12-24 Esmeraldas  
  - 4-8 Chatarra de Netherite
  - 3-6 Libros Encantados
  - 1-2 Lingotes de Netherite
  - 1-3 Bloques de Diamante
- 1200 puntos de experiencia

**💀 RAID PESADILLA** - El desafío definitivo
- 10-15 mobs FANTASMA invencibles durante 24 segundos
- Efectos visuales: Invisibilidad + Brillo para verlos
- Velocidad II para mayor dificultad
- Sistema de timer: después de 24s los mobs se vuelven vulnerables
  - Explosión de partículas al volverse vulnerable
  - Sonido de cura de aldeano zombi
- Recompensas x6:
  - 12-30 Diamantes
  - 18-36 Esmeraldas
  - 6-12 Chatarra de Netherite
  - 5-10 Libros Encantados
  - 2-4 Lingotes de Netherite
  - 2-5 Bloques de Diamante
  - **1 SPAWNER ALEATORIO** de: Zombie, Skeleton, Spider, Creeper, Blaze o Iron Golem
- 2500 puntos de experiencia

#### Sistema de Spawners
- ✨ Los spawners tienen el mob configurado automáticamente
- ✨ Nombre personalizado: "Spawner de [Mob]"
- ✨ Selección aleatoria de la lista de spawner-types

### 🔧 Mejoras Técnicas
- Nuevo sistema de configuración extendido para efectos de poción
- Multiplicador de vida configurable por dificultad
- Modo Ghost con timer automático
- Sistema de metadata mejorado para tracking de mobs
- Soporte completo para BlockStateMeta en spawners

### ⚖️ Balanceo
- Probabilidades ajustadas:
  - Fácil: 50% → 40%
  - Medio: 35% → 30%
  - Difícil: 15% → 20%
  - Infernal: 0% → 8%
  - Pesadilla: 0% → 2%

### 🐛 Correcciones
- Mejora en la aplicación de efectos de poción a mobs
- Sistema de invulnerabilidad temporal para Ghost Mobs
- Limpieza automática de efectos al volverse vulnerable

---

## [v1.0.0] - Lanzamiento Inicial

### Características Base
- Sistema de raids automáticos
- 3 dificultades: Fácil, Medio, Difícil
- Sistema de recompensas configurable
- Comandos de administración
- Sistema de scheduler automático
- Configuración completa en config.yml
