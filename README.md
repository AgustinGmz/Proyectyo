¿Qué permite hacer este proyecto?
➕ Gestión de gastos
Agregar un nuevo gasto (ej: comida, transporte, ocio).
Cada gasto normalmente incluye:
Nombre o descripción
Monto (cantidad de dinero)
Fecha (opcional, pero recomendable)
Categoría (opcional)
📊 Cálculo automático
El sistema suma todos los gastos.
Muestra un total general (en tu caso: $0.00 cuando no hay datos).
Se actualiza automáticamente al agregar o eliminar gastos.
🗂 Lista de gastos
Mostrar todos los gastos en una lista.
Si no hay gastos, mostrar mensaje tipo:
“No hay gastos” (como en tu imagen).
❌ Eliminar gastos
Permite borrar un gasto específico.
Al eliminarlo, el total se recalcula.
✏️ (Opcional) Editar gastos
Modificar un gasto ya creado (monto, nombre, etc.).
🚫 ¿Qué NO debería hacer el sistema?
❌ No permitir datos inválidos
No aceptar gastos con monto negativo.
No permitir campos vacíos obligatorios (como monto o nombre).
Evitar texto donde debería ir un número.
❌ No perder consistencia del total
El total debe siempre coincidir con la suma real de la lista.
No debe quedar desactualizado tras agregar/eliminar.
❌ No mostrar datos incorrectos
Si no hay gastos, el total debe ser $0.00.
No inventar valores ni mantener datos “fantasma”.
⚙️ Reglas de funcionamiento (lógica básica)
Si la lista está vacía → mostrar “No hay gastos”.
Si agregas un gasto → se suma al total.
Si eliminas un gasto → se resta del total.
El total siempre debe recalcularse desde la lista real.
