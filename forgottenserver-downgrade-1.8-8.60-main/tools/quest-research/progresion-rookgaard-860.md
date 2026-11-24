# Progresión de Rookgaard · Tibia 8.60

El personaje de prueba Slayer pruebas se creó en la cuenta del personaje
Slayer, como Druid de nivel 1, con 0 EXP y grupo normal. Su posición de
inicio es PreRook, `31976,32277,7`. En el lanzamiento clásico, los
personajes empiezan sin vocación y eligen una después del nivel 8, en
Island of Destiny. El Druid de prueba permite revisar Astra con la vocación
solicitada y lleva una configuración distinta a la del inicio clásico.

| Hito | EXP total |
| --- | ---: |
| Nivel 1 | 0 |
| Nivel 2 | 100 |
| Nivel 5 | 800 |
| Nivel 8 | 4 200 |
| Nivel 20 | 98 800 |
| Nivel 200 | 129 389 800 |

Santiago y Zirella dan 100 y 50 EXP respectivamente. Al terminar ambos
encargos se llega al nivel 2 y faltan 4 050 EXP para el nivel 8.
La base recomendada para la prueba clásica es ×1. El parche de marzo de
2010 confirma el +50 % Premium en las primeras dos horas de stamina,
de 42 a 40 horas. Probar primero la base sin bonificaciones y luego
el caso Premium por separado.

## Cotejo de Mateuz

- `config.lua` aplica EXP, habilidades y magia ×1 sin tramos y conserva la
  stamina Premium. La creación nativa usa nivel 1, vocación 0 y PreRook.
  MyAAC usa `Rook Sample` y PreRook, inicia habilidades en 10 y no copia
  inventario para una muestra sin vocación. La prueba web transaccional
  comprobó esos valores y se revirtió.
- Revisar las tasas base, de nivel bajo, stamina y bonos que multiplica
  `default_onGainExperience.lua`. Para la prueba base, usar una etapa ×1
  sin XP Boost, Prey, criatura potenciada o influenciada, ni bonus de reset.
  La recarga moderna en zona de protección y con entrenadores está
  desactivada. La recarga normal de stamina sigue habilitada.
- `FirstItems` omite PreRook. Queda probar la creación nativa y el primer
  ingreso con un personaje nuevo. Slayer pruebas es un Druid ya existente
  que sirve para pruebas de combate separadas.

## Axe Fighting y ritmo de combate

El primer tramo usaba ×113 para habilidades y ×38 para magia. Un intento
de Axe Fighting que cuenta multiplicado por 113 supera los 50 intentos
del primer avance. En la curva sin vocación que usa Mateuz, pasar de 10 a
11 en Axe, Sword o Club requiere 50 intentos válidos, de 11 a 12 requiere
100 y de 12 a 13 requiere 200. Las habilidades empiezan en 10 y magia en 0.
La EXP de una muerte y los intentos de combate se registran por separado.
La cucaracha da 0 EXP. Si recibe un golpe válido, puede contar un intento
del arma usada. El intervalo base de las vocaciones clásicas es 2 s.

La regla de la época exige hacer daño periódicamente para seguir sumando
intentos de melee. El entrenamiento sin conexión de las Training Schools
apareció en 9.60. La opción de entrenar al dormir está apagada.

[Referencia histórica de entrenamiento en Rookgaard](https://forums.tibiabr.com/threads/threads/34578-Mat%C3%A9ria-treinando-t%C3%A9cnicas-de-defesa-em-Rookgaard%21)
· [Training Schools](https://tibia.fandom.com/wiki/Training_School)

| Criatura | EXP base en Mateuz | EXP esperada a ×1 sin bonos |
| --- | ---: | ---: |
| Cockroach | 0 | 0 |
| Rat | 5 | 5 |
| Cave Rat | 10 | 10 |
| Wolf | 18 | 18 |
| Troll | 20 | 20 |
| Orc | 25 | 25 |

Medir en una instancia aislada la EXP antes y después de cada muerte
individual y cada entrega del tutorial. Registrar el tiempo, curaciones y
oro al llegar al nivel 8. Las tasas de habilidades y magia se verifican por
separado, porque su configuración también usa multiplicadores por tramos.

[Tabla oficial de experiencia](https://www.tibia.com/library/?subtopic=experiencetable)
· [Tutorial e Island of Destiny](https://www.tibia.com/news/?id=785&subtopic=newsarchive)
· [Parche de stamina de marzo de 2010](https://www.tibia.com/news/?id=1263&subtopic=newsarchive)

## Comparativa de progresion para pruebas 8.60

EXP, habilidades y mana gastado usan una tasa base x1 en la configuracion
local y en la plantilla. Los tramos acelerados quedan vacios y la curva
alternativa de requisitos queda desactivada. El calculo de EXP de caza
aplica la tasa del servidor y la stamina. La EXP de los encargos se
entrega aparte. Con stamina Premium entre 42 y mas de 40 horas, la caza
rinde x1.5. A 14 horas o menos rinde x0.5, y a cero rinde x0. La
recuperacion offline usa 3 minutos por punto de stamina hasta 40 horas
y 10 minutos por punto al recuperar las dos horas Premium.

| Habilidad | Progreso inicial en Mateuz |
| --- | ---: |
| Fist, Club, Sword y Axe, 10 a 11 | 50 intentos validos |
| Distance, 10 a 11 | 30 puntos de entrenamiento |
| Shielding, 10 a 11 | 100 intentos validos |
| Fishing, 10 a 11 | 20 puntos de entrenamiento |
| Magic Level, 0 a 1 | 1 600 de mana gastado que cuente |

El siguiente Magic Level, de 1 a 2, pide 1 760 de mana para Sorcerer
y Druid, 2 240 para Paladin, 4 800 para Knight y 6 400 sin vocacion.
Estos valores proceden de la formula y las vocaciones de Mateuz.
Un punto de entrenamiento es la unidad que el servidor acredita, y
no equivale necesariamente a una accion en todas las habilidades.

En Lua se comprobaron las tasas de EXP de caza para cuenta gratis,
Premium, stamina baja y stamina cero, una criatura que da 0 EXP,
una entrega de EXP sin criatura y el bloqueo del multiplicador de
Battle Pass cuando el sistema esta desactivado. Para la comparativa
en Astra, usar personajes con progreso inicial conocido y registrar
EXP, stamina, habilidad, porcentaje y mana al inicio y al final.
