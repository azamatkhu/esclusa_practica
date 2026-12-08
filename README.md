# Act32 - La esclusa

## Prueba inicial

Al principio, el dron activa el sensor pero jugador no puede activar. Y, también al tocar a la zona de salida no sale el texto de que nivel esta completo.
Eso pasa porque sensor tiene mascara de 3, osea esta probando la capa de colisión de 3. Pero, el jugador tiene colisión puesta a 2 y el dron tiene puesto a 3.

## Cambio de colisiones y mascaras
He cambiado que sensor tenga la mascara 1 y jugador tiene capa de colisiones a 1. Ahora, si pasa el jugador sensor abre la puerta, y el dron no activa el sensor.
Para que se activa solamente una vez, he cambiado en `_on_sensor_body_entered(cuerpo: Node2D)` que variable `activaciones` se pone a 1 después de pasar el sensor.

Y al final, puse que la mascara de zona de salida sea 1, para que cuando el jugador entre en la zona, se sale el texto "Entrega completada. Pulsa R para repetir."

## Otra prueba
Con estos cambios, dron no se activa el sensor, y jugador pisando el sensor abre la puerta cambiando contador a 1.

## Cambiar una regla de esclusa
He planificado un nivel con múltiples drones con sus rutas y obstáculos diferentes, haciendo un tipo de juego imposible. En el jugador.gd, tengo implementado un método respondiendo al señal `_on_area_2d_body_entered()`. En este método, si jugador toca dron se emita señal `jugador_muerto` y jugador se desaperece.

En esclusa.gd, se recibe el señal `jugador_muerto` de jugador, y muestra el texto "JUGADOR MUERTO". Así, si jugador pierda, necesita reiniciar el nivel pulsando R.

Al comprobar, el nivel funciona bien y las colisiones no crean ninguna error.
