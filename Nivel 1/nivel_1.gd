extends Node2D

var el_juego_termino = false

func juego_terminado():
	$Jugador/JuegoTerminado.show()
	#el_juego_termino = true
	$Jugador.estado = $Jugador.DEAD
