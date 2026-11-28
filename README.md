* He añadido una plataforma en el centro y acortado las otras 2, para que el jugador tenga que subirse a ella.

* Mi idea principal era que al subirse se cayera la plataforma, pero se caia todo el rato sin tocarla.
* He usado la ia para que me guie paso a paso que tenia que hacer.
* La plataforma central ha de ser rigidBody, no puede ser Area2D, y tiene que estar congelada. Cuando el jugador toca la plataforma
se lanza una señal que hace quye deje de estar congelada la plataforma y la afecte la gravedad.
* En el jugador, en el apartado Inspector - CollisionObject2D - Collision - Layer , he tenido que marcar el 1, porque sino 
la plataforma central no caia.

* He añadido una segunda plataforma debajo que funciona como colchoneta
* Un problema que me sale es que si el personaje sube a la central y dejo que se caiga con la plataforma, atraviesa la colchoneta sin rebotar,
si cae solo rebota bien.

* He cerido que saliera rebotado hacia delante y he puesto esto
extends Area2D

const FUERZA_REBOTE = -700.0

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		body.velocity.y = FUERZA_REBOTE
		body.velocity.x = FUERZA_REBOTE

pero no era lo que esperaba y rebota hacia atrás. He buscado como generar un número
aleatorio, como random en java y he puesto lo siguiente, que genera un número aleatorio
entre -700  y 700, para que se aleatorio que se desplace hacia delante o atrás.
extends Area2D

const FUERZA_REBOTE = -700.0

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		body.velocity.y = FUERZA_REBOTE
		body.velocity.x = randi_range(-700,700)




* He bajado el número que aparece en frenado esperando que frenara más rápido,
pero es al revés.
He puesto el valor en 999 para que frene en seco. Estaba en 110, que parecía deslizarse.

* He aumentado la aceleracción a 280, que estaba en 190, y parecía que tardaba mucho en 
coger la velocidad punta.
