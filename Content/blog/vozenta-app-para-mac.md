---
title: Vozenta: de una necesidad personal a mi próxima app para Mac
subtitle: Empecé transcribiendo mis clases de Swift y he terminado preparando una app para transcribir audio y vídeo en local, sin cuentas ni servidores externos.
date: 2026-12-16
author: Raúl Gallego
tags: Vozenta, Swift, Producto
image: https://kontroldev.github.io/vozenta-app-para-mac-blog-card.png
alt: Portada de Vozenta con un MacBook mostrando la pantalla de bienvenida «Transcribe audio y vídeo en tu Mac», el icono de la app y dos tarjetas con los primeros bocetos y el flujo de la aplicación
---

# Vozenta: de una necesidad personal a mi próxima app para Mac

Hay proyectos que nacen porque quieres crear algo nuevo y otros porque necesitas solucionar un problema que tienes en tu día a día.

Vozenta nació de lo segundo.

## Todo empezó mientras estudiaba Swift

Durante mi formación en el Swift Developer Program de Apple Coding Academy, impartido por Julio César Fernández, buscaba una manera de aprovechar mejor las clases y el material del curso.

Quería transcribir las clases de Julio para proporcionar ese contenido como contexto a Claude y poder utilizarlo como una herramienta de apoyo en mi formación. Así podía repasar conceptos, resolver dudas y profundizar en aquello que estaba aprendiendo.

Para ello utilizaba una página web que me permitía transcribir archivos de audio y vídeo. Funcionaba, pero tenía sus limitaciones y dependía de un servicio externo.

Hasta que un día, cansado de esas limitaciones, me hice una pregunta:

**¿Y por qué no desarrollo mi propia aplicación para Mac?**

Una aplicación que me permitiera descargar los modelos de Whisper, transcribir las clases directamente en mi Mac y obtener el texto sin necesidad de registrarme en ningún servicio ni depender de Internet para realizar las transcripciones, una vez descargado el modelo.

Y así empezó todo.

En aquel momento no pensaba en publicar una aplicación en la App Store. Simplemente quería solucionar una necesidad personal utilizando aquello que estaba aprendiendo: Swift.

## Antes de abrir Xcode

Una de las cosas que he aprendido durante mi formación con Julio César Fernández es que desarrollar una aplicación no consiste únicamente en abrir Xcode y empezar a escribir código.

Hay un trabajo previo que, aunque muchas veces no se ve, también forma parte del desarrollo de software.

No tengo veinte años de experiencia como desarrollador iOS, pero eso no significa que no pueda aplicar las mismas metodologías y buenas prácticas que utilizan los profesionales con años de experiencia.

Y precisamente eso es lo que quiero compartir en este artículo: mi proceso.

En aquel momento, la aplicación ni siquiera se llamaba Vozenta. Su nombre inicial era Transcribener.

Lo primero que hice fue coger esa idea que tenía en la cabeza e intentar darle un poco de orden.

## Mi primer diagrama de flujo: Freeform

Antes de pensar en colores, iconos o interfaces, necesitaba entender cómo debía funcionar la aplicación.

¿Qué ocurre cuando el usuario selecciona un archivo? ¿Qué pasa si no tiene descargado el modelo de transcripción? ¿Cómo llega desde un archivo de audio hasta un texto que puede corregir y exportar?

De esas preguntas salió mi primer diagrama de flujo en Freeform.

<img src="/vozenta-diagrama.webp" alt="Diagrama de flujo original realizado en Freeform" class="article-image">

*Primer diagrama de flujo realizado en Freeform, cuando Vozenta todavía se llamaba Transcribener.*

No es el diagrama más complejo del mundo, ni pretendía que lo fuera. Su objetivo era ayudarme a visualizar el funcionamiento de la aplicación antes de empezar a desarrollarla.

Algo tan sencillo como esto me permitió organizar las ideas y empezar a entender qué necesitaba construir.

## De Freeform a Figma

Una vez tenía más o menos claro el funcionamiento, tocaba pensar en cómo quería que el usuario interactuara con la aplicación.

Así que abrí Figma.

Y ahí empezó otra aventura.

Hice bocetos, cambié pantallas, eliminé elementos, volví a añadirlos y, después de lo que parecieron doscientos bocetos, acabé quedándome con aquellos que más se acercaban a la aplicación que tenía en mi cabeza.

<img src="/vozenta-bocetos.webp" alt="Primeros bocetos originales de Vozenta en Figma" class="article-image">

*Primeros bocetos realizados en Figma, dando forma a la aplicación antes de comenzar su desarrollo en Xcode.*

En estos primeros diseños ya estaban presentes algunas de las ideas que quería desarrollar:

- Una interfaz sencilla para importar archivos de audio y vídeo.
- La gestión de los modelos de transcripción.
- El procesamiento local.
- Una biblioteca de transcripciones.
- La posibilidad de corregir y exportar los textos.
- Una posible versión Pro.

Evidentemente, no todo ha terminado siendo exactamente como lo imaginé en aquellos primeros bocetos.

Pero también es parte del proceso. Una cosa es diseñar una aplicación en Figma y otra muy diferente es conseguir que todo funcione cuando empiezas a escribir código.

## Y ahora sí, toca abrir Xcode

Con las ideas algo más organizadas, los diagramas y los primeros diseños, llegó el momento de ponerse manos a la obra.

Abrir Xcode y empezar a convertir todo aquello en una aplicación real.

Durante el desarrollo he ido aprendiendo, encontrando problemas, cambiando decisiones y descubriendo cosas que no había tenido en cuenta al principio.

Poco a poco, aquella herramienta que había creado para transcribir mis clases de Swift empezó a convertirse en algo más.

Lo mejor de todo es que estaba desarrollando una aplicación que me ayudaba a estudiar el mismo lenguaje con el que la estaba construyendo.

Swift ayudándome a aprender Swift.

## ¿Y si la comparto con los demás?

Después de utilizar la aplicación durante un tiempo y comprobar lo útil que me resultaba para mi formación, volví a hacerme otra pregunta:

**Si a mí me está funcionando tan bien, ¿por qué no ofrecerla también a otras personas?**

Soy consciente de que existen otras aplicaciones que hacen cosas muy parecidas. No pretendo haber inventado nada nuevo.

Pero Vozenta me hace especial ilusión.

No solo porque nació de una necesidad real, sino porque ha sido un proyecto en el que he podido aplicar todo ese proceso de desarrollo que he aprendido durante mi formación.

Desde los primeros diagramas de flujo y los bocetos en Figma hasta el desarrollo en Xcode, pasando por todas esas pequeñas decisiones que hay que tomar para convertir una idea en una aplicación.

Y, sobre todo, quería mantener aquello que me llevó a crearla: una aplicación que pudiera transcribir audio y vídeo en local, sin necesidad de crear una cuenta y sin tener que enviar mis archivos a servidores externos para transcribirlos.

## De Transcribener a Vozenta

Lo que empezó siendo una pequeña herramienta privada para repasar las clases de Swift terminó teniendo su propia identidad, su propio nombre y una nueva finalidad.

Hoy, mientras escribo estas líneas, Vozenta ya se encuentra en fase beta a través de TestFlight, con las compras integradas preparadas.

Quién me iba a decir, cuando estaba haciendo aquellos primeros diagramas y bocetos, que acabaría preparando esta aplicación para su publicación.

Todavía queda trabajo por hacer, cosas que mejorar y, seguramente, muchos errores de los que aprender.

Pero mirar atrás y ver aquellos primeros bocetos de Figma, sabiendo que hoy tengo una aplicación funcionando, es una de las cosas que más satisfacción me produce de todo este proceso.

## Mucho más que escribir código

He querido escribir este artículo porque muchas veces compartimos nuestras aplicaciones cuando están terminadas, pero pocas veces mostramos todo lo que hay detrás.

Los diagramas, los bocetos, las dudas, las decisiones, los cambios y las horas de aprendizaje.

No llevo veinte años desarrollando aplicaciones. Todavía tengo muchísimo que aprender, y precisamente eso es lo que me gusta de este camino.

Pero cada proyecto me permite poner en práctica aquello que he aprendido y seguir creciendo como desarrollador.

Quiero agradecer también a Julio César Fernández y a Apple Coding Academy, no solo por enseñarme Swift, sino por enseñarme a afrontar el desarrollo de una aplicación desde mucho antes de abrir Xcode.

Vozenta es, en parte, el resultado de ese aprendizaje.

Lo curioso de toda esta historia es que empecé desarrollando una aplicación para ayudarme a estudiar Swift y he terminado aprendiendo todavía más Swift desarrollándola.

Y eso, independientemente de cómo funcione Vozenta cuando llegue a la App Store, ya ha merecido la pena.

Nos vemos en el próximo artículo.

**Seguimos aprendiendo. Seguimos desarrollando.**

*KontrolDev*
