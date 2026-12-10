package;

import flixel.FlxG;
import flixel.FlxState;
import flixel.text.FlxText;
import flixel.util.FlxColor;

class PlayState extends FlxState
{
	// ── VARIABLES ──────────────────────────────────────
	// Una variable es una "cajita" con nombre donde guardas un valor.
	// :String = guarda texto.   :Int = guarda números enteros.

	var mensaje:String = "Hola, esto es una variable"; // cajita de texto
	var vecesPulsadas:Int = 0; // cajita de número (empieza en 0)

	// Estas cajitas guardan los textos que se ven en pantalla
	var texto:FlxText;
	var pista:FlxText;

	// ── CREATE: se ejecuta UNA vez al abrir el juego ──
	override public function create()
	{
		super.create();

		texto = new FlxText(0, 0, FlxG.width, mensaje, 28);
		texto.alignment = CENTER;
		texto.y = FlxG.height / 3;
		add(texto);

		pista = new FlxText(0, 0, FlxG.width, "Pulsa ESPACIO", 14);
		pista.alignment = CENTER;
		pista.y = FlxG.height / 2;
		pista.color = FlxColor.GRAY;
		add(pista);
	}

	// ── UPDATE: se ejecuta 60 veces por segundo ──
	// Aquí el juego "pregunta" todo el tiempo: ¿se pulsó algo?
	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		// ── IF / ELSE ──────────────────────────────────
		// "SI se acaba de pulsar ESPACIO, haz esto:"
		if (FlxG.keys.justPressed.SPACE)
		{
			vecesPulsadas = vecesPulsadas + 1; // suma 1 a la cajita
			mensaje = "Has pulsado ESPACIO " + vecesPulsadas + " veces";
			texto.text = mensaje; // actualiza lo que se ve en pantalla

			// IF ANIDADO: un SI dentro de otro SI
			// SI ya llevas 10 o más pulsaciones...
			if (vecesPulsadas >= 10)
			{
				texto.text = "¡10 veces! Eres persistente";
				texto.color = FlxColor.YELLOW;
			}
		}
		// ELSE (sino): aquí iría lo que pasa si NO se pulsa ESPACIO
	}
}
