package;

import flixel.FlxG;
import flixel.FlxState;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.util.FlxColor;

class PlayState extends FlxState
{
	// ── VARIABLES ──────────────────────────────────────
	// Una variable es una "cajita" con nombre donde guardas un valor.
	// :String = guarda texto.   :Int = guarda números enteros.

	var mensaje:String = "Placeholder"; // cajita de texto
	var mensajenegro:String = "Que pasa we";
	var vecesPulsadas:Int = 0; // cajita de número (empieza en 0)

    // Aqui van los sprites que estan en pantalla, como el personaje, enemigos, etc.
	var bg:FlxSprite;
	var amol:FlxSprite;
	var piso:FlxSprite;
	
	// Contador de FPS
	var fpsFrames:Int;
	var fpsTime:Float;

	// Estas cajitas guardan los textos que se ven en pantalla
	var fps:FlxText;
	var texto:FlxText;
	var texto2:FlxText;
	var pista:FlxText;

	// ── CREATE: se ejecuta UNA vez al abrir el juego ──
	override public function create()
	{
		super.create();

		bg = new FlxSprite(200, 140);
		bg.scale.set(3.5, 3);
		bg.loadGraphic("assets/stageback.png");
		add(bg);
		
		piso = new FlxSprite(250, 450);
		piso.scale.set(15, 3.5);
		piso.loadGraphic("assets/floor-test.png");
		add(piso);

		amol = new FlxSprite(250, 367);
		amol.scale.set(2.3, 2.3);
		amol.loadGraphic("assets/amol-test.png");
		add(amol);

		texto = new FlxText(0, 0, FlxG.width, mensaje, 28);
		texto.alignment = CENTER;
		texto.y = FlxG.height / 8;
		add(texto);

		texto2 = new FlxText(0, 0, FlxG.width, mensajenegro, 28);
		texto2.alignment = CENTER;
		texto2.y = FlxG.height / 3 + 50;
		add(texto2);

		pista = new FlxText(0, 0, FlxG.width, "Pulsa ARRIBA", 14);
		pista.alignment = CENTER;
		pista.y = FlxG.height / 2;
		pista.color = FlxColor.GRAY;
		add(pista);

		fps = new FlxText(10, 10, 200, "FPS: 0", 14);
		add(fps);

		// Contador de FPS (medidor hecho a mano)
		fpsFrames = 0; // cuántos frames pasaron en el último segundo
		fpsTime = 0; // cuántos segundos acumulamos
	}

	// ── UPDATE: se ejecuta 60 veces por segundo ──
	// Aquí el juego "pregunta" todo el tiempo: ¿se pulsó algo?
	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		// ── CONTADOR DE FPS ────────────────────────────
		fpsFrames = fpsFrames + 1; // suma 1 al contador de frames
		fpsTime = fpsTime + elapsed; // acumula el tiempo (elapsed = segundos desde el frame anterior)

		if (fpsTime >= 1) // SI ya pasó 1 segundo...
		{
			fps.text = "FPS: " + fpsFrames; // muestra cuántos frames hubo
			fpsFrames = 0; // reinicia el contador
			fpsTime = 0; // reinicia el reloj
		}

		// ── IF / ELSE ──────────────────────────────────
		// "SI se acaba de pulsar ARRIBA, haz esto:"
		if (FlxG.keys.justPressed.UP)
		{
			vecesPulsadas = vecesPulsadas + 2; // suma 1 a la cajita

			// IF ANIDADO: un SI dentro de otro SI
			// SI ya llevas 10 o más pulsaciones...
			if (vecesPulsadas >= 20)
			{
				texto.text = "Presionaste 20 waos";
				texto2.text = "Viva Jhonny";
				texto.color = FlxColor.WHITE;
			}

			if (vecesPulsadas <= 20)
			{
				texto.text = "Te falta presionar "+ vecesPulsadas +" waos";
				texto.color = FlxColor.RED;
			}
		}

		if (FlxG.keys.justPressed.LEFT)
		{
			amol.velocity.x = -600;
			amol.flipX = false;
		}
		else if (FlxG.keys.justPressed.RIGHT)
		{
			amol.velocity.x = 600;
			amol.flipX = true;
		}
		else
		{
			amol.velocity.x = 0;
		}
	}
}
