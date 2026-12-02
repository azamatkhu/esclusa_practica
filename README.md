# Act32 - La esclusa

## Prueba inicial

Al principio, el dron activa el sensor pero jugador no puede activar. Eso pasa porque sensor tiene mascara de 3, osea esta probando la capa de colisión de 3. Pero, el jugador tiene colisión puesta a 2 y el dron tiene puesto a 3.

He cambiado que sensor tenga la mascara 1 y jugador tiene capa de colisiones a 1. Ahora, si pasa el jugador sensor abre la puerta, y el dron no activa el sensor.
