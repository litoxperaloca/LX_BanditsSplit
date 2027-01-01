<p align="center"><a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3831311369"><img src=".github/img/portada.es.jpg" alt="Bandits Split. Los bandidos ya saben que son dos." width="100%"></a></p>

<p align="center">
  <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3831311369"><img src=".github/img/b-steam.es.svg" alt="Bajalo gratis en Steam"></a>
  <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204"><img src=".github/img/b-orig.es.svg" alt="Mod original"></a>
  <a href="https://steamcommunity.com/id/litoxperaloca/myworkshopfiles/?appid=108600"><img src=".github/img/b-todos.es.svg" alt="Todos los mods LX"></a>
</p>

<div align="center">

[English](README.md) · **Español** · [Русский](README.ru.md)

`Project Zomboid B42.21+` · `CC0` · [Novedades](CHANGELOG.md)

</div>

# LX Bandits Split-Screen Fix

En pantalla dividida toda acción de los bandidos caía sobre el jugador 1, sin importar a quién apuntaran. El jugador 2 era un fantasma que no recibía golpes ni generaba consecuencias.

<table>
  <tr>
    <td width="33%" valign="top">Persiguen, golpean y disparan a quien tienen enfrente, no siempre al jugador 1.</td>
    <td width="33%" valign="top">Los compañeros siguen a quien los reclutó.</td>
    <td width="33%" valign="top">Incursiones y flechas de aviso para cada jugador, en su mitad.</td>
  </tr>
</table>

<h3><img src=".github/img/t-hace.es.svg" alt="Qué hace" width="100%"></h3>

- **El daño va al jugador correcto.** Los bandidos detectan, persiguen, golpean, disparan y empujan a quien realmente están enfrentando, en vez de mandar todo al jugador 1. El empujón en particular ahora solo alcanza a un jugador que esté genuinamente al lado del bandido.
- **Los jugadores dejan de ser indistinguibles.** Fuera del multijugador online, Bandits le daba a todos los jugadores el mismo ID de personaje — literalmente el número 1. Para la IA, el jugador 2 no era otra persona. Ahora cada jugador local tiene un ID estable, y el jugador 1 conserva el viejo así que las partidas existentes siguen funcionando.
- **La visibilidad usa tu propia luz.** Qué tan visible es un personaje se calculaba siempre con el nivel de luz del jugador 1, que incluye su cono de visión. Ahora a cada jugador se lo juzga por el suyo.
- **Los compañeros siguen a quien los reclutó.** Un compañero reclutado seguía al jugador 1 sin importar quién lo hubiera reclutado. Ahora sigue a su propio dueño, y si no, al jugador local vivo más cercano.
- **Las incursiones y la IA de ambiente se reparten.** Las incursiones aparecen alrededor de cualquier jugador. La charla de los bandidos y los sonidos de tareas usan al jugador más cercano en vez del 1. El contador de bajas de la pantalla de personaje muestra las bajas del jugador de esa pantalla.
- **Marcadores de incursión para todos.** La flecha que avisa que llega un grupo era solo del jugador 1, y quedaba justo sobre la línea del medio. Ahora cada uno tiene la suya, en su mitad, con su distancia y su dirección.
- **Los bandidos investigan ruidos de cualquiera *(opcional)*.** Cuando cualquier jugador local hace un ruido fuerte — un disparo, una alarma, golpear una puerta — los bandidos hostiles que lo escucharon guardan el lugar y van a revisarlo. Bandits ya camina hasta una posición recordada cuando no ve a nadie; esto solo hace que ambos jugadores puedan generar una. Interruptor y umbral de ruido en las opciones.
- **Menos trabajo con muchos zombis.** Bandits revisa a cada zombi en cada cuadro, aunque no haya ningún bandido. Un zombi común sin bandidos a menos de unas 40 casillas ahora se revisa uno de cada cinco cuadros. Los zombis nuevos, los que se arrastran, los que se están muriendo y los que están por convertirse en bandidos se siguen revisando en el momento. En una partida online no hace nada.

<h3><img src=".github/img/t-instalar.es.svg" alt="Instalación" width="100%"></h3>

**Necesita:** [Bandits](https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204).

1. **Suscribite.** [LX Bandits Split-Screen Fix](https://steamcommunity.com/sharedfiles/filedetails/?id=3831311369) y [Bandits](https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204) en Steam, que los descarga solo.
2. **Poné el LX abajo.** En **Mods**, en el menú principal, activá todos y dejá este después de Bandits. El `mod.info` ya lo declara. Con activarlo una vez alcanza para todos los jugadores. Las partidas guardadas tienen su propia lista: cambiala también ahí.

<details>
<summary><b>Instalar a mano</b></summary>

1. Descargá [el ZIP](https://github.com/litoxperaloca/LX_BanditsSplit/archive/refs/heads/main.zip) y descomprimilo.
2. Cambiale el nombre a la carpeta `LX_BanditsSplit-main` por `LX_BanditsSplit` y copiala a tu carpeta de mods:
   - Windows: `C:\Users\<vos>\Zomboid\mods\`
   - Linux: `~/Zomboid/mods/`
   - macOS: `~/Library/Application Support/Zomboid/mods/`
3. Tiene que quedar `...\Zomboid\mods\LX_BanditsSplit\42\mod.info`. Abrí el juego, entrá a **Mods** y activalo.

</details>

<h3><img src=".github/img/t-opciones.es.svg" alt="Opciones" width="100%"></h3>

Opciones → MODS → **LX Bandits: arreglo de pantalla dividida**. Los arreglos de pantalla dividida están siempre activos; las opciones controlan la IA opcional de investigar ruidos, su radio mínimo y la revisión más liviana de los zombis.

### Notas

- **Los archivos de Bandits nunca se distribuyen ni se pisan.** Se leen de tu copia instalada al cargar, se parchean en memoria y se ejecutan desde ahí — así esto siempre corre sobre la versión de Bandits que tengas, y no se redistribuye nada de Bandits.
- Cada parche se compara contra un fragmento exacto esperado. Si Bandits se actualiza y un fragmento deja de coincidir, ese parche se omite, el código original corre sin cambios y se avisa en pantalla al empezar la partida.
- Al iniciar la partida se imprime en `console.txt` un resumen de cuántos parches se aplicaron.
- Debe cargar **después** de Bandits. El `loadModAfter` ya lo declara.

<a name="mods"></a>

<h3><img src=".github/img/t-suite.es.svg" alt="Más mods para dos" width="100%"></h3>

**Los mods preguntan por «el jugador». Siempre contesta el 1.** La pantalla dividida es la modalidad con más bugs de la B42 estable, y los mods que valen la pena están pensados para un jugador o para online. Con mando es peor: el apuntado nuevo ni siquiera deja dispararle a un zombi en el suelo. Los mods LX cierran esa brecha. Cada uno funciona por separado: instalá solo los que precises.

<p align="center">
<a href="https://github.com/litoxperaloca/LX_SplitAim"><img src=".github/img/m-split-aim.jpg" alt="Split Aim. Volvé a pegarle al que está en el piso." width="15%"></a>
<img src=".github/img/m-bandits-split-aca.jpg" alt="Bandits Split. Los bandidos ya saben que son dos." width="15%">
<a href="https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad"><img src=".github/img/m-extraction.jpg" alt="Extraction Mode. Entren los dos. Salgan los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TaxiDriver"><img src=".github/img/m-taxi-driver.jpg" alt="Taxi Driver. Pedí un taxi en pleno apocalipsis." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS"><img src=".github/img/m-juan-de-los-muertos.jpg" alt="Juan de los Muertos. Matamos a sus seres queridos. ¿En qué le puedo servir?" width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_ALifeSplit"><img src=".github/img/m-a-life-split.jpg" alt="A-Life Split. Los NPC ven a los dos. Y actúan en consecuencia." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_CoopFixes"><img src=".github/img/m-coop-fixes.jpg" alt="Co-op Fixes. El parche que hay que poner primero." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HeliPackSplit"><img src=".github/img/m-heli-pack.jpg" alt="Heli Pack Split. El jugador 2 también vuela." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE"><img src=".github/img/m-joyride.jpg" alt="Joyride Split. Uno maneja. El otro dispara desde el techo." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand"><img src=".github/img/m-companion-command.jpg" alt="Companion Command. Una cuadrilla para cada uno." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING"><img src=".github/img/m-quick-build.jpg" alt="Quick Build. Construí sin abrir la ventana gigante." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE"><img src=".github/img/m-starter-kit.jpg" alt="Starter Kit. Escopeta, machete y mochila desde el minuto uno." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE"><img src=".github/img/m-skills-boost.jpg" alt="Skills Boost. Arrancá peleando, no subiendo niveles." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NextGenNPCSplit"><img src=".github/img/m-nextgen-npc.jpg" alt="NextGen NPC Split. Amy cocina para los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC"><img src=".github/img/m-living-npc.jpg" alt="Living NPC Split. Dos familias. Una pantalla." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend"><img src=".github/img/m-revive-friend.jpg" alt="Revive Friend Split. Un botón para levantar a tu amigo." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo"><img src=".github/img/m-yo-te-llevo.jpg" alt="Yo Te Llevo Split. Herido en la pierna, al hombro del otro." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL"><img src=".github/img/m-last-hospital.jpg" alt="Last Hospital Split. La misma historia, contada a los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me"><img src=".github/img/m-stay-with-me.jpg" alt="Stay With Me Split. Ella se queda con los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod"><img src=".github/img/m-girlfriend.jpg" alt="Girlfriend Mod Split. Una pareja para cada uno." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TheodoreSplit"><img src=".github/img/m-theodore.jpg" alt="Theodore Split. Tu hijo por fin los ve a los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NPCBasesSplit"><img src=".github/img/m-npc-bases.jpg" alt="NPC Bases Split. El mapa se sigue poblando mientras viajan." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HydeCoSplit"><img src=".github/img/m-underground.jpg" alt="Knox Underground Split. Bajen los dos. Cada uno con su máscara." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER"><img src=".github/img/m-texture-optimizer.jpg" alt="Texture Optimizer. Aparece un auto y la pantalla no se congela." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_GunworksSplit"><img src=".github/img/m-gunworks.jpg" alt="Gunworks Split. La granada cae donde apuntás." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_LifestyleSplit"><img src=".github/img/m-lifestyle.jpg" alt="Lifestyle Split. Bailen juntos. El mundo ya se terminó." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_RasBodySplit"><img src=".github/img/m-ras-body.jpg" alt="ra’s Body Split. El jugador 2 vuelve tal como lo dejaste." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp"><img src=".github/img/m-bandits-vehicles.jpg" alt="Bandits Vehicles Split. Vienen en auto. Y ahora van por los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs"><img src=".github/img/m-low-pc.jpg" alt="Better Performance. Que la pila de muertos no te frene el juego." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE"><img src=".github/img/m-split-performance.jpg" alt="Split-Screen Performance. El juego pinta todo dos veces. Este mod lo reparte." width="15%"></a>
</p>

<details>
<summary><b>Qué hace cada uno</b></summary>

- [LX Split Aim](https://github.com/litoxperaloca/LX_SplitAim). Volvé a pegarle al que está en el piso.
- [LX Extraction Mode Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad). Entren los dos. Salgan los dos.
- [LX Taxi Driver](https://github.com/litoxperaloca/LX_TaxiDriver). Pedí un taxi en pleno apocalipsis.
- [LX Juan de los Muertos](https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS). Matamos a sus seres queridos. ¿En qué le puedo servir?
- [LX A-Life Split-Screen Fix](https://github.com/litoxperaloca/LX_ALifeSplit). Los NPC ven a los dos. Y actúan en consecuencia.
- [LX Coop Fixes](https://github.com/litoxperaloca/LX_CoopFixes). El parche que hay que poner primero.
- [LX Heli Pack Split-Screen Fix](https://github.com/litoxperaloca/LX_HeliPackSplit). El jugador 2 también vuela.
- [LX Joyride Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE). Uno maneja. El otro dispara desde el techo.
- [LX Companion Command Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand). Una cuadrilla para cada uno.
- [LX Split-Screen Quick Build](https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING). Construí sin abrir la ventana gigante.
- [LX Split-Screen Welcome Package](https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE). Escopeta, machete y mochila desde el minuto uno.
- [LX Split-Screen Skills Boost](https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE). Arrancá peleando, no subiendo niveles.
- [LX NextGen NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_NextGenNPCSplit). Amy cocina para los dos.
- [LX Living NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC). Dos familias. Una pantalla.
- [LX Revive Friend Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend). Un botón para levantar a tu amigo.
- [LX Yo Te Llevo Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo). Herido en la pierna, al hombro del otro.
- [LX Last Hospital Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL). La misma historia, contada a los dos.
- [LX Stay With Me Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me). Ella se queda con los dos.
- [LX Girlfriend Mod Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod). Una pareja para cada uno.
- [LX Theodore Split-Screen Fix](https://github.com/litoxperaloca/LX_TheodoreSplit). Tu hijo por fin los ve a los dos.
- [LX NPC Bases Split-Screen Fix](https://github.com/litoxperaloca/LX_NPCBasesSplit). El mapa se sigue poblando mientras viajan.
- [LX HydeCo Underground Split-Screen Fix](https://github.com/litoxperaloca/LX_HydeCoSplit). Bajen los dos. Cada uno con su máscara.
- [LX Split-Screen Texture Optimizer](https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER). Aparece un auto y la pantalla no se congela.
- [LX Gunworks Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_GunworksSplit). La granada cae donde apuntás.
- [LX Lifestyle Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_LifestyleSplit). Bailen juntos. El mundo ya se terminó.
- [LX ra's Body Mod Split-Screen Fix](https://github.com/litoxperaloca/LX_RasBodySplit). El jugador 2 vuelve tal como lo dejaste.
- [LX Bandits Vehicles Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp). Vienen en auto. Y ahora van por los dos.
- [LX Better Performance on Low PCs](https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs). Que la pila de muertos no te frene el juego.
- [LX Split-Screen Performance](https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE). El juego pinta todo dos veces. Este mod lo reparte.

</details>

¿Te arregló el coop? Un [pulgar arriba en Steam](https://steamcommunity.com/sharedfiles/filedetails/?id=3831311369) lleva diez segundos y hace que otros lo encuentren. ¿Encontraste un error? [Contalo acá](https://github.com/litoxperaloca/LX_BanditsSplit/issues) y sumá el final de tu archivo `console.txt`.

Si estos mods te arreglaron el coop, podés invitarme un café.

<a href="https://ko-fi.com/T2O829VMQJ"><img src=".github/img/b-cafe.es.svg" alt="Invitame un café"></a>

### Licencia

**CC0 1.0 Universal**, dominio público. Hacé lo que quieras: copialo, modificalo, metelo en un modpack, publicalo, vendelo. No hace falta permiso ni crédito (aunque siempre se agradece). Ver [`LICENSE`](LICENSE).

<p align="center"><sub>Mods hechos por <a href="https://github.com/litoxperaloca">litoxperaloca</a>, sin relación con The Indie Stone. Project Zomboid es de ellos y cada mod original es de su autor.</sub></p>
