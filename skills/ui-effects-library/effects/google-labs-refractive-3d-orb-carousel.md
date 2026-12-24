# Google Labs Project Genie 3D Refractive Orb Carousel (Esferas de Cristal 3D com Projeção DOM)

**Inspiração:** `https://labs.google/fx/projectgenie` (vitrine 3D dentro do hub `labs.google/fx`)  
**Tags:** `3d`, `webgl`, `threejs`, `shader`, `fresnel`, `refracao`, `carrossel`, `dark-mode`, `google`

## Quando usar
- Showcases imersivos de mundos virtuais, jogos, vídeos 360°, portfólios 3D, coleções de arte generativa ou experiências interativas em modo escuro cinematográfico (`#000000`)
- Quando cards 2D retangulares não transmitem profundidade suficiente e você quer apresentar cada projeto dentro de uma "esfera de vidro/lente olho-de-peixe" viva

## Por que funciona (regras técnicas chave)
- **Transição Wireframe → Esfera Refrativa:** durante o carregamento das texturas, a cena exibe uma esfera técnica de latitude/longitude em wireframe preto-e-branco super elegante, dissolvendo suavemente para esferas de vidro refrativo quando pronta.
- **Shader Fisheye + Rim Light Fresnel:** cada esfera (`SphereGeometry(1, 64, 64)`) mapeia a textura/preview do mundo distorcendo radialmente as coordenadas UV perto das bordas rasantes (`pow(1.0 - dot(normal, viewDir), 2.5)` — efeito lente bola de cristal) somado a um brilho especular Fresnel branco/cromático na borda da esfera central ativa, enquanto as esferas laterais recuam no arco 3D com exposição atenuada.
- **Projeção 3D → DOM Acessível com Depth-Sorting:** em vez de desenhar textos borrados dentro do WebGL, o centro 3D de cada esfera é projetado a cada frame para coordenadas de tela (`vector.project(camera)`) posicionando âncoras HTML reais (`translate3d(x, y, 0)`) com `z-index` inteiro calculado pela distância até a câmera — garantindo tipografia HTML cristalina (ex.: par editorial `Space Grotesk` + `Fraunces Italic`) e acessibilidade total por teclado/clique.

## Prompt pronto

```text
Crie um carrossel 3D interativo "Refractive Crystal World-Orb Carousel" em Three.js (ou WebGL puro) sobre fundo preto cinematográfico (`#000000`) inspirado na vitrine Project Genie em labs.google/fx/projectgenie:

- Disponha 5 a 7 esferas de alta subdivisão (`64×64`) ao longo de um arco horizontal 3D (`x = Math.sin(theta) * R`, `z = Math.cos(theta) * R - R`), permitindo girar o arco por arraste horizontal (`pointermove`), scroll/wheel ou clique nas esferas laterais com interpolação amortecida.
- Enquanto texturas carregam (ou como camada sutil de entrada), exiba uma malha wireframe geodésica/lat-long minimalista que faz crossfade para o material refrativo.
- No `ShaderMaterial` de cada esfera:
  1. Aplique distorção radial estilo lente olho-de-peixe/cristal nas bordas usando o ângulo de visão (`fresnel = pow(1.0 - max(dot(vNormal, viewDir), 0.0), 2.4)`).
  2. Adicione rim light especular intenso na esfera frontal ativa e atenue brilho/escala das esferas periféricas conforme o ângulo no arco.
- Projete a posição 3D de cada esfera para 2D (`vector.project(camera)`) a cada frame para sincronizar badges/títulos HTML reais via `translate3d(px, py, 0)` e `z-index` ordenado pela profundidade Z.
- Combine tipografia editorial contrastante nos títulos: sans geométrica limpa (`Space Grotesk` / `Inter`) + serif itálica expressiva (`Fraunces` peso 300 italic).
```

## Referências técnicas observadas
- **Site original:** `https://labs.google/fx/projectgenie` (`.control-layout-preview-canvas`, `canvas[data-engine="three.js r180"]`)
- **Par tipográfico observado no Labs FX:** `Google Sans` / `Space Grotesk` + `Fraunces` (optical size `9..144`, `300 italic`) + `Space Mono` para metadados técnicos.
