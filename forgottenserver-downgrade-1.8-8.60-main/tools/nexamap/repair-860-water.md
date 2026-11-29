# Reparar agua de 8.60 en NexaMap

En un mapa guardado con el catálogo OTB de Mateuz 8.60, abre
**Map → Repair 8.60 Water…**. El cuadro muestra los candidatos
conectados al mar y los aislados antes de aplicar. La operación
queda en el historial de Deshacer. Usa **File → Save As…** para
guardar una copia y conservar el OTBM de partida.

El reparador comprueba que el cliente sea 8.60 y que el catálogo
reconozca los IDs de agua con correspondencia 1:1. Los suelos
`4654` y `4655` y el sprite reservado `4653` en tiles sin
suelo son candidatos. Solo se cambian los que enlazan con mar
ordinario por vecinos del mismo piso, incluso a través de otros
candidatos. Los ítems con Action ID o Unique ID se conservan.

| Client ID | Catálogo Mateuz |
| --- | --- |
| `4597–4602` | Agua marina base y variantes usadas para sustituir |
| `4603–4608` | Pasto |
| `4609–4614` | Variantes temporales de agua que vuelven a `4597–4602` |
| `4653` | Sprite reservado |
| `4654–4655` | Agua somera fuera de la paleta de mar ordinario |

## Verificación

El OTBM publicado `176b637` contiene **40,483 candidatos**. El análisis
de conectividad en lectura detectó **40,481** para reparar y **2**
aislados. Filas `4653`, `4654` y `4655` aportaron respectivamente
10,815, 15,213 y 14,453 de los conectados.

Se compiló NexaMap Release x64 y se ejecutó el menú sobre una muestra
de nueve tiles. La copia exportada cambió exactamente `4654 → 4599`,
`4655 → 4600` y `4653 → 4601`. La comparación binaria por tile
conservó pasto, mar ordinario, el sprite superpuesto, un Action ID y
el candidato aislado. Deshacer restauró los tres candidatos en la
vista previa. El OTBM global se inspeccionó en modo lectura.

El [parche de NexaMap](repair-860-water.patch) incluye la acción y su
entrada de menú. Desde la raíz del código fuente de NexaMap, verifica
que el parche sea compatible y después aplica y compila en Release.

```powershell
git apply --check "C:/ruta/repair-860-water.patch"
git apply "C:/ruta/repair-860-water.patch"
```
