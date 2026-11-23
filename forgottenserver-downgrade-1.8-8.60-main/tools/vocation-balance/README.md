# Balance de vocaciones en Mateuz 8.60

La comparación usa Sorcerer, Druid, Paladin y Knight sin promoción. La primera ronda utiliza personajes normales de nivel 100 en la instancia aislada. Los rangos de esta ficha proceden del código del servidor y representan valores brutos antes de armadura, resistencias, mitigación, reglas PvP o redondeo del motor.

## Primera ronda en Astra

Los cuatro personajes se conectaron juntos. Se fijó nivel 100, Magic Level 50 para Sorcerer y Druid, 22 para Paladin y 8 para Knight. Las skills Sword, Club, Axe y Distance se fijaron en 80. Knight usó Sword, Paladin usó Bow y Arrows. Los dos casters llevaron sus armas, por lo que seleccionar al objetivo podía añadir un golpe básico al lanzar un hechizo.

| Ventana de observación | Cambio de vida observado |
| --- | --- |
| Sorcerer lanzó Energy Strike al Knight | −101 HP |
| Druid lanzó Energy Strike al Knight | −82 HP |
| Paladin lanzó Divine Missile con arco equipado | −111 HP en dos cambios. La muestra mezcla daño del hechizo y del ataque básico. |
| Paladin atacó con arco durante unos 1,100 ms | −225 HP en cuatro cambios observados |
| Druid lanzó Heal Friend al Knight | +519 HP efectivos. El objetivo quedó al máximo. |
| Knight atacó con Sword durante unos 1,100 ms | −101 HP al Druid en cuatro cambios observados |
| Knight lanzó Berserk | −53 HP al Druid y −56 HP al Sorcerer |

El muestreo de cliente registra cambios de vida cada 300 ms. Puede agrupar eventos muy cercanos. Cada fila es una sola ventana PvP y sirve para comprobar la ejecución, con especial atención a la cadencia y a los ataques básicos que se combinan con magias. Las diferencias de daño de Energy Strike por sí solas requieren repeticiones a igual nivel y Magic Level para estimar su distribución.

[Registro de Astra](ronda-100-astra.log)

## Referencia de fórmulas

| Prueba | Nivel 50, perfil bajo | Nivel 100, perfil base | Nivel 150, perfil alto |
| --- | --- | --- | --- |
| Energy Strike, Sorcerer y Druid | ML 30, 60–90 | ML 50, 98–144 | ML 70, 136–198 |
| Heal Friend, Druid | ML 30, 344–405 | ML 50, 574–675 | ML 70, 804–945 |
| Divine Missile, Paladin | ML 12, 41–64 | ML 22, 70–104 | ML 32, 99–144 |
| Berserk, Knight con arma ATK 25 | Skill 60, 58–151 | Skill 80, 80–195 | Skill 100, 102–239 |
| Ataque normal, arma ATK 25 y postura ofensiva | Skill 60, máximo 147 | Skill 80, máximo 200 | Skill 100, máximo 253 |

Las cantidades se redondearon al entero más cercano para mostrar la comparación. En ataque normal la fórmula es la de daño bruto máximo del arma, con factor ofensivo 1. El daño a distancia también depende de acertar, de la munición y de la distancia al objetivo.

## Separar nivel, skill y equipo

- Congelar el equipo, las promociones, las posturas, los bonos, las protecciones y el objetivo. Hacer una serie cambiando solo el nivel y otra cambiando solo Magic Level o la skill del arma. La tabla anterior combina ambos cambios como referencia.
- Con el resto fijo, subir 50 niveles añade 10 a ambos extremos de Energy Strike, Divine Missile y Heal Friend. En Berserk añade 11. Esto permite distinguir el efecto del nivel del efecto de entrenar una skill.
- A nivel fijo, 20 puntos de Magic Level agregan 28–44 de daño bruto a Energy Strike y 220–260 de curación bruta a Heal Friend. Medir curación efectiva sobre un objetivo con vida faltante y medir el maná consumido aparte.
- Para Sword, Club y Axe, igualar ATK, tipo de daño y demás atributos antes de comparar skills. Subir 20 puntos de skill con ATK 25 eleva el máximo bruto del ataque normal en unos 43 puntos, con postura ofensiva. Evaluar el equipo real en otra serie.
- Para Paladin, comparar el arco y su munición con distancia fija y registrar impactos y fallos. Divine Missile usa Magic Level. Para Sorcerer y Druid, registrar el ataque de varita o rod por separado de hechizos y runas.
- En PvE, usar el mismo objetivo y registrar daño por golpe, DPS, fallos, curación efectiva por maná y tiempo para derribarlo. En PvP, usar un personaje con protección y equipo fijos y registrar los resultados aparte. Usar al menos 30 intentos por condición para comparar medianas y dispersión.

## Parámetros que pueden dominar la comparación

Las cuatro vocaciones base tienen `attackspeed="250"` en `vocations.xml`. El motor puede aplicar bonificaciones de equipo y dual wield. Conviene medir el intervalo efectivo antes de decidir si se ajusta daño, cadencia o equipo. Energy Strike comparte fórmula entre Sorcerer y Druid. Heal Friend y el conjunto de hechizos disponibles son factores distintos del daño bruto de ese hechizo compartido.

Separar también la velocidad de entrenamiento del daño a una skill dada. El XML usa multiplicadores distintos para el coste de Magic Level y de Distance, mientras que Sword, Club y Axe comparten el mismo multiplicador dentro de cada vocación base. Un arma del mismo ATK y daño físico permite aislar la skill de ataque. El equipo real puede marcar diferencias por atributos adicionales.

[Vocaciones](../../data/XML/vocations.xml) · [Fórmula de armas](../../src/weapons.cpp) · [Energy Strike](../../data/scripts/spells/attack/sorcerer/energy_strike.lua) · [Heal Friend](../../data/scripts/spells/healing/heal_friend.lua) · [Divine Missile](../../data/scripts/spells/attack/paladin/divine_missile.lua) · [Berserk](../../data/scripts/spells/attack/knight/berserk.lua)
