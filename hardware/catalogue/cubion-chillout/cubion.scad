// CUBION DU CHILLOUT (24.11.2026,  : « prépare les fichiers 3D à imprimer pour le cubion du chillout : 1 face veroboard, 1 face breadboard,
// 1 face knobs et boutons, une face connecteurs, une face de dessus écran, rien dessous » ; le vocal : « l'armature d'abord, puis les faces se clipsent »).
// Une armature (les 12 arêtes d'un cube, ouverte sur les 6 côtés, une feuillure sur les 5 côtés qui reçoivent une face) + 5 faces qui s'y clipsent
// (deux bossettes par bord de face, deux creux dans la feuillure : ça clique). Dessous : rien (ouvert).
// Tout est paramétrable. Export : openscad -D 'PIECE="armature"' -D COTE=100 -o armature.stl cubion.scad
//   PIECE : armature | veroboard | breadboard | boutons | connecteurs | ecran | tout (l'aperçu monté)
PIECE = "tout";
COTE = 104;        // l'arête extérieure du cube (104 : Pi 4/3, écran 3,5" et demi-breadboard passent entre les arêtes, 88 mm ; 64 : Pi Zero + mini-breadboard)
BORD = 8;          // la largeur des arêtes de l'armature
FEUIL = 3;         // de combien la face dépasse sur l'arête (la feuillure)
EP = 3;            // l'épaisseur d'une face
JEU = 0.3;         // le jeu entre la face et sa feuillure (à ajuster selon l'imprimante)
BOSSE = 0.6;       // le rayon des bossettes du clip (elles dépassent de 0,3 mm dans la feuillure : ça clique sans forcer)
// (24.11,  : « mettre des aimants dans les coins, comme ça je peux avoir un truc pour grab les faces et les faire tenir ; plus tard, une armature
// extérieure en TPU ») : un renfort dans chaque coin de face (la feuillure ne fait que 3 mm) avec le logement d'un aimant disque, le même logement
// dans la face en face. Aimants néodyme 6 × 2 mm (une taille courante) ; collés à la colle cyano, POLARITÉ : voir LISEZMOI.
ECRAN = "hdmi35";  // hdmi35 : 3,5" HDMI (fenêtre 74 × 49,5, fixations 58 × 49) ; tft24 : l'Open-Smart 2,4" ILI9340 du MakeLab (zone visible 48,96 × 36,72 ; ses fixations : à mesurer)
AIMANTS = true;
AIM_D = 4;          // le diamètre de l'aimant (24.11 : les disques néodyme 4 x 2 du MakeLab, 50 pièces)
AIM_H = 2;          // son épaisseur
AIM_JEU = 0.2;      // le jeu du logement (diamètre et profondeur)
AIM_ARM = "carre"; // l'armature : "carre" (CARRE, comme les faces ; défaut depuis le 01.12,  « les aimants carrés partout »), "disque" ou "bloc" (les blocs 8 x 5 x 3 du MakeLab, posés en travers du coin)
BLOC = [8, 5, 3];
// (30.11, « aimants : 5mmx5mmx1,5mm et aimant 2 : 5mmx8mmx3mm » ; « on a plus d'aimant rond ») : les faces et les bions prennent les
// petits aimants carrés ; l'armature garde les blocs 8 x 5 x 3 (AIM_ARM = "bloc")
AIM_FACE = "carre"; // les logements des faces et des bions : "disque" (AIM_D x AIM_H) ou "carre" (CARRE) ; (01.12, « des trous carrés pour tous les nouveaux trucs ») : carré par défaut
CARRE = [5, 5, 1.5];
module logement_face() { if (AIM_FACE == "carre") translate([-(CARRE[0] + AIM_JEU) / 2, -(CARRE[1] + AIM_JEU) / 2, 0]) cube([CARRE[0] + AIM_JEU, CARRE[1] + AIM_JEU, CARRE[2] + AIM_JEU]);
  else cylinder(d = AIM_D + AIM_JEU, h = AIM_H + AIM_JEU); }
GOUSSET = 11;       // le côté du renfort de coin
// (01.12.2026,  : « les aimants c'est cool, mais il faut aussi pouvoir visser les faces si besoin ») : une vis M3 à chaque coin, à côté de
// l'aimant, sur la diagonale vers l'extérieur ; elle tombe dans le renfort de coin (et la barre) : une armature déjà imprimée se perce à travers
// le trou de la face (foret de 2,5 mm, 6 mm de profondeur). Vis M3 × 8 à tête cylindrique (tête de 5,5 mm : elle tient sur la face).
VIS = false;
VIS_D = 3.4;        // le trou de passage dans la face
VIS_AVANT = 2.5;    // l'avant-trou dans le renfort : la vis se taraude dans le PLA
VIS_DIAG = 5;       // sa distance au centre de l'aimant, sur la diagonale (1,1 mm de paroi avec un bloc 8 x 5, 1,6 mm avec un disque 4)
$fn = 40;

OUV = COTE - 2 * BORD;          // l'ouverture d'un côté
PL  = OUV + 2 * FEUIL;          // la place d'une face dans la feuillure
FACE = PL - 2 * JEU;            // la face elle-même
GRAND = COTE >= 90;   // 100 mm ne suffit pas : un écran 3,5" fait 85,4 mm, l'ouverture serait de 84

// ---------- l'armature ----------
module feuillure() { translate([-PL / 2, -PL / 2, COTE / 2 - EP]) cube([PL, PL, EP + 1]); }
module creux() {   // les creux du clip, dans les murs de la feuillure
  for (s = [-1, 1]) for (k = [-1, 1]) {
    translate([s * PL / 2, k * PL / 6, COTE / 2 - EP / 2]) sphere(r = BOSSE + 0.15);
    translate([k * PL / 6, s * PL / 2, COTE / 2 - EP / 2]) sphere(r = BOSSE + 0.15);
  }
}
// les 5 côtés qui reçoivent une face : dessus (+z), et les 4 côtés ; dessous : ouvert, sans feuillure
COTES = [[0, 0, 0], [90, 0, 0], [-90, 0, 0], [0, 90, 0], [0, -90, 0]];
// les 4 coins d'une ouverture (côté +z) : le centre du logement de l'aimant
function coins() = [for (sx = [-1, 1]) for (sy = [-1, 1]) [sx * (OUV / 2 - GOUSSET / 2 + FEUIL / 2), sy * (OUV / 2 - GOUSSET / 2 + FEUIL / 2)]];
function vis_coins() = [for (c = coins()) [c[0] + sign(c[0]) * VIS_DIAG / sqrt(2), c[1] + sign(c[1]) * VIS_DIAG / sqrt(2)]];
module trous_vis_face() { if (VIS) for (v = vis_coins()) translate([v[0], v[1], -1]) cylinder(d = VIS_D, h = EP + 2, $fn = 24); }
module avant_trous_armature() { if (VIS) for (v = vis_coins()) translate([v[0], v[1], COTE / 2 - EP - 6.5]) cylinder(d = VIS_AVANT, h = 6.6, $fn = 20); }
module goussets() { for (c = coins()) translate([c[0] - GOUSSET / 2, c[1] - GOUSSET / 2, COTE / 2 - EP - 6]) cube([GOUSSET, GOUSSET, 6]); }
module logements_armature() { for (c = coins())
  if (AIM_ARM == "bloc") translate([c[0], c[1], COTE / 2 - EP - BLOC[2] - AIM_JEU]) rotate(c[0] * c[1] > 0 ? -45 : 45) translate([-(BLOC[0] + AIM_JEU) / 2, -(BLOC[1] + AIM_JEU) / 2, 0]) cube([BLOC[0] + AIM_JEU, BLOC[1] + AIM_JEU, BLOC[2] + AIM_JEU + 0.01]);
  else if (AIM_ARM == "carre") translate([c[0] - (CARRE[0] + AIM_JEU) / 2, c[1] - (CARRE[1] + AIM_JEU) / 2, COTE / 2 - EP - CARRE[2] - AIM_JEU]) cube([CARRE[0] + AIM_JEU, CARRE[1] + AIM_JEU, CARRE[2] + AIM_JEU + 0.01]);   /* (01.12) les aimants carrés aussi dans l'armature */
  else translate([c[0], c[1], COTE / 2 - EP - AIM_H - AIM_JEU]) cylinder(d = AIM_D + AIM_JEU, h = AIM_H + AIM_JEU + 0.01); }
module armature() {
  difference() {
    union() {
      difference() {
        translate([-COTE / 2, -COTE / 2, -COTE / 2]) cube(COTE);
        cube([OUV, OUV, COTE + 2], center = true);
        cube([OUV, COTE + 2, OUV], center = true);
        cube([COTE + 2, OUV, OUV], center = true);
      }
      if (AIMANTS || VIS) for (r = COTES) rotate(r) goussets();
    }
    for (r = COTES) rotate(r) { feuillure(); creux(); if (AIMANTS) logements_armature(); avant_trous_armature(); }
  }
}
module armature_ancienne() {
  difference() {
    translate([-COTE / 2, -COTE / 2, -COTE / 2]) cube(COTE);
    // les ouvertures, de part en part, sur les trois axes
    cube([OUV, OUV, COTE + 2], center = true);
    cube([OUV, COTE + 2, OUV], center = true);
    cube([COTE + 2, OUV, OUV], center = true);
    for (r = COTES) rotate(r) { feuillure(); creux(); }
  }
}

// ---------- une face : la plaque, ses bossettes, et ce qu'on y perce ----------
module plaque() { difference() { union() { plaque_pleine(); tenons(); } if (AIMANTS) for (c = coins()) translate([c[0], c[1], -0.01]) logement_face(); trous_vis_face(); trous_technic(); } }
module plaque_pleine() {
  translate([-FACE / 2, -FACE / 2, 0]) cube([FACE, FACE, EP]);
  for (s = [-1, 1]) for (k = [-1, 1]) {
    translate([s * FACE / 2, k * PL / 6, EP / 2]) sphere(r = BOSSE);
    translate([k * PL / 6, s * FACE / 2, EP / 2]) sphere(r = BOSSE);
  }
}
module trou(d) { translate([0, 0, -1]) cylinder(d = d, h = EP + 6); }   /* (01.12) EP + 6 : traverse aussi les tenons LEGO */
module fente(l, h, r = 1) { translate([0, 0, -1]) linear_extrude(EP + 6) offset(r) square([l - 2 * r, h - 2 * r], center = true); }
// ▦ LEGO ET TECHNIC (01.12.2026,  : « il me faut le plus de pièces possibles, et aussi mélanger ça avec les lego et le spiderbot ») :
//   LEGO = true : des tenons sur le dessus de la face (Ø 4,8, 1,7 mm, au pas de 8 mm) : les briques LEGO s'y clipsent ;
//   TECHNIC = true : une grille de trous Technic (Ø 4,9 au pas de 8 mm) : les axes, les goupilles, les poutres LEGO Technic s'y fixent.
//   Les deux gardent les coins libres (les aimants, les vis) : une marge de LEGO_MARGE mm.
LEGO = false;
TECHNIC = false;
LEGO_PAS = 8;
LEGO_MARGE = 12;
function grille_lego() = let(n = floor((FACE - 2 * LEGO_MARGE) / LEGO_PAS), o = -(n - 1) * LEGO_PAS / 2) [for (i = [0 : n - 1]) for (j = [0 : n - 1]) [o + i * LEGO_PAS, o + j * LEGO_PAS]];
module tenons() { if (LEGO) for (p = grille_lego()) translate([p[0], p[1], EP - 0.01]) cylinder(d = 4.8, h = 1.71, $fn = 20); }
module trous_technic() { if (TECHNIC) for (p = grille_lego()) translate([p[0], p[1], -1]) cylinder(d = 4.9, h = EP + 6, $fn = 20); }

// 1. veroboard : une grille de trous M3 au pas de 10 mm (des entretoises pour n'importe quelle plaque, et le Raspberry Pi) + la fente des câbles
module veroboard() {
  n = floor((FACE - 14) / 10);
  difference() {
    plaque();
    for (i = [0 : n]) for (j = [0 : n]) translate([(i - n / 2) * 10, (j - n / 2) * 10, 0]) trou(3.2);
    translate([0, -FACE / 2 + 7, 0]) fente(GRAND ? 30 : 18, 5);
    // (24.11,  : « matos : Raspberry Pi 3 Model B+ ») : ses 4 trous M2,5 (58 × 49), entre ceux de la grille ; en 64 mm, aucun Pi ne passe (48 mm)
    if (GRAND) for (x = [-29, 29]) for (y = [-24.5, 24.5]) translate([x, y + 5, 0]) trou(2.8);
  }
}
// 2. breadboard : une cuvette pour la breadboard collée (demi : 82,5 × 54,5 ; mini : 47 × 35), percée pour les fils
module breadboard() {
  bx = GRAND ? 83.2 : 47.6; by = GRAND ? 55.2 : 35.6;
  difference() {
    plaque();
    translate([-bx / 2, -by / 2, EP - 1.4]) cube([bx, by, 2]);
    translate([0, 0, 0]) fente(bx - 16, 6);
    translate([0, by / 2 + (FACE / 2 - by / 2) / 2, 0]) fente(GRAND ? 40 : 24, 4);
  }
}
// 3. knobs et boutons : des potentiomètres (axe 7 mm, avec l'ergot anti-rotation) en haut, des boutons 12 mm en bas, un interrupteur
module boutons() {
  np = GRAND ? 3 : 2; nb = GRAND ? 4 : 2; pas = FACE / (np + 1); pasb = FACE / (nb + 1);
  difference() {
    plaque();
    for (i = [1 : np]) translate([-FACE / 2 + i * pas, FACE / 5, 0]) { trou(7.4); translate([6.5, 0, 0]) trou(3.2); }
    for (i = [1 : nb]) translate([-FACE / 2 + i * pasb, -FACE / 5, 0]) trou(12.3);
    translate([0, -FACE / 2 + 8, 0]) trou(6.3);
  }
}
// 4. connecteurs : USB-A, USB-C, HDMI, jack 3,5, jack d'alimentation, et une fenêtre pour les fils
module connecteurs() {
  s = GRAND ? 1 : 0.7;
  difference() {
    plaque();
    translate([-FACE / 4, FACE / 4, 0]) fente(13.6, 6, 0.6);
    translate([ FACE / 4, FACE / 4, 0]) fente(13.6, 6, 0.6);
    translate([-FACE / 4, 0, 0]) fente(9.4, 3.6, 1.6);
    translate([ FACE / 4, 0, 0]) fente(15.6, 6.4, 0.6);
    translate([-FACE / 4, -FACE / 4, 0]) trou(6.3);
    translate([ FACE / 4, -FACE / 4, 0]) trou(8.3);
    if (GRAND) translate([0, -FACE / 2 + 7, 0]) fente(24, 5);
  }
}
// 5. écran (dessus) : la fenêtre d'un écran de Pi 3,5" (zone visible 73,4 × 49 ; fixations 58 × 49, M2,5) ; en 64 mm : un écran 1,54" (≈ 28 × 28)
module ecran() {
  wx = ECRAN == "tft24" ? 50 : (GRAND ? 74 : 28); wy = ECRAN == "tft24" ? 38 : (GRAND ? 49.5 : 28);
  difference() {
    plaque();
    fente(wx, wy, 1);
    if (ECRAN == "tft24") { }   // les trous de l'écran 2,4" : à mesurer sur la carte, puis à poser ici
    else if (GRAND) for (x = [-29, 29]) for (y = [-24.5, 24.5]) translate([x, y, 0]) trou(2.8);
    else for (x = [-16, 16]) for (y = [-16, 16]) translate([x, y, 0]) trou(2.4);
  }
}

// (24.11,  : « un moyen d'ajouter des boutons, des knobs, des sliders et des manettes dessus moi-même ») : une face PERSO, faite d'une liste
// [type, x, y, angle] (en mm, depuis le centre de la face) ; c'est ce que l'éditeur de faces envoie (POST /px/cubion/face : le serveur écrit PERSO)
PERSO = [];
module composant(t, a, w = 0, h = 0) {
  rotate(a) {
    if (t == "trous4") for (x = [-1, 1]) for (y = [-1, 1]) translate([x * (w / 2 - 3.5), y * (h / 2 - 3.5), 0]) trou(3.2);   // une plaque (veroboard) de w x h : ses 4 trous M3 à 3,5 mm des bords
    else if (t == "fenetre") fente(w, h, 1);
    else if (t == "rond") trou(w);   // un trou rond de Ø libre (un PIR, un capteur, un passe-câble)   // une fenêtre w x h (une breadboard qu'on voit de l'autre côté, un écran)
    if (t == "bouton12") trou(12.3);
    else if (t == "bouton16") trou(16.3);
    else if (t == "arcade24") trou(24.2);
    else if (t == "arcade30") trou(30.2);
    else if (t == "pot") { trou(7.4); translate([6.5, 0, 0]) trou(3.2); }
    else if (t == "slider45") fente(47, 2.8, 1);
    else if (t == "slider60") fente(62, 2.8, 1);
    else if (t == "joystick") { trou(26); for (x = [-13.25, 13.25]) for (y = [-10.25, 10.25]) translate([x, y, 0]) trou(3.2); }
    else if (t == "interrupteur") trou(6.3);
    else if (t == "led5" || t == "led5r" || t == "led5v" || t == "led5b" || t == "led5j" || t == "led5w" || t == "led5rgb") trou(5.2);
    else if (t == "led3") trou(3.2);
    else if (t == "encodeur") { trou(7.2); translate([7.8, 0, 0]) trou(2.6); }
    else if (t == "usbc") fente(9.4, 3.6, 1.6);
    else if (t == "jack") trou(6.3);
    else if (t == "camera") { trou(8); for (x = [-10.5, 10.5]) for (y = [-2.5, 10]) translate([x, y, 0]) trou(2.2); }   // la caméra du Pi (v2 / v3 : 25 x 24, objectif 8 mm, fixations M2 21 x 12,5)
    else if (t == "hp28") for (r = [0, 5, 10]) for (k = [0 : (r == 0 ? 0 : 360 / (r * 1.2))  : 359]) rotate(k) translate([r, 0, 0]) trou(2.2);   // la grille d'un haut-parleur de 28 mm
    else if (t == "hp40") for (r = [0, 5, 10, 15]) for (k = [0 : (r == 0 ? 0 : 360 / (r * 1.2))  : 359]) rotate(k) translate([r, 0, 0]) trou(2.2);
    else if (t == "micro") { trou(3); for (k = [0 : 60 : 359]) rotate(k) translate([3.5, 0, 0]) trou(1.6); }   // un micro (capsule 6 mm, ou une carte I2S)
    else if (t == "fente") fente(20, 5);
    // (01.12) le matos du MakeLab : les cotes standard des boîtiers
    else if (t == "sg90") { fente(23.0, 12.6, 0.6); for (x = [-13.9, 13.9]) translate([x, 0, 0]) trou(2.2); }   // un servo SG90 (22,5 x 12,2), ses pattes à 27,8 mm (vis M2)
    else if (t == "servo-std") { fente(40.8, 20.4, 0.8); for (x = [-24.75, 24.75]) for (y = [-5, 5]) translate([x, y, 0]) trou(4.2); }   // un servo standard (40 x 20) : 4 trous à 49,5 x 10
    else if (t == "nema17") { trou(22.6); for (x = [-15.5, 15.5]) for (y = [-15.5, 15.5]) translate([x, y, 0]) trou(3.4); }   // un NEMA 17 : le centrage Ø 22, 4 vis M3 à 31 mm
    else if (t == "28byj") { translate([0, 8, 0]) trou(9.6); for (x = [-17.5, 17.5]) translate([x, 0, 0]) trou(4.2); }   // un 28BYJ-48 : l'axe décalé de 8 mm, les oreilles à 35 mm
    else if (t == "technic") trou(4.9);   // un trou LEGO Technic
  }
}
module perso() { difference() { if (LEGER) plaque_legere(); else plaque(); for (c = PERSO) translate([c[1], c[2], 0]) composant(c[0], c[3], len(c) > 4 ? c[4] : 0, len(c) > 5 ? c[5] : 0); } }

// ◌ LA FACE LÉGÈRE (24.11,  : « imprimer toutes les faces ce soir pour poser mes connecteurs ; que ça tienne, mais le moins de filament possible,
// le plus rapide possible ; les capteurs qu'on peut visser, on les visse ») : un cadre (la feuillure, les bossettes, les aimants), une grille au pas
// du bion (16 mm), et autour de chaque composant juste la matière qui le tient. Tout le reste : du vide.
LEGER = false;
CADRE = FEUIL + JEU + 3.5;   // la largeur du cadre : ce qui repose sur la feuillure + de quoi tenir
BARRE = 2.4;                 // la largeur des barres de la grille
GRILLE = 16;                 // leur pas (le pas du bion)
module empreinte(t, a, w = 0, h = 0) {   // la matière autour d'un composant (2D), avant qu'on le perce
  rotate(a) {
    if (t == "trous4") for (x = [-1, 1]) for (y = [-1, 1]) translate([x * (w / 2 - 3.5), y * (h / 2 - 3.5)]) circle(d = 11, $fn = 40);
    else if (t == "fenetre") difference() { square([w + 8, h + 8], center = true); square([w - 0.1, h - 0.1], center = true); }
    else if (t == "rond") circle(d = w + 8);
    else if (t == "bouton12") circle(d = 20);
    else if (t == "bouton16") circle(d = 24);
    else if (t == "arcade24") circle(d = 33);
    else if (t == "arcade30") circle(d = 39);
    else if (t == "pot") hull() { circle(d = 16); translate([6.5, 0]) circle(d = 8); }
    else if (t == "encodeur") hull() { circle(d = 16); translate([7.8, 0]) circle(d = 8); }
    else if (t == "slider45") square([55, 10], center = true);
    else if (t == "slider60") square([70, 10], center = true);
    else if (t == "joystick") square([36, 30], center = true);
    else if (t == "interrupteur" || t == "jack") circle(d = 14);
    else if (t == "led3") circle(d = 9);
    else if (t == "usbc") square([17, 11], center = true);
    else if (t == "camera") translate([0, 3.75]) square([30, 22], center = true);
    else if (t == "hp28") circle(d = 30);
    else if (t == "hp40") circle(d = 40);
    else if (t == "micro") circle(d = 14);
    else if (t == "fente") square([26, 11], center = true);
    else circle(d = 11);   // les LED 5 mm
  }
}
module plaque_legere() {
  difference() {
    union() {
      linear_extrude(EP) intersection() {
        square([FACE, FACE], center = true);
        union() {
          difference() { square([FACE, FACE], center = true); square([FACE - 2 * CADRE, FACE - 2 * CADRE], center = true); }
          for (c = coins()) translate(c) square([GOUSSET, GOUSSET], center = true);
          for (k = [-FACE / 2 + GRILLE : GRILLE : FACE / 2 - 1]) { translate([k, 0]) square([BARRE, FACE], center = true); translate([0, k]) square([FACE, BARRE], center = true); }
          for (c = PERSO) translate([c[1], c[2]]) empreinte(c[0], c[3], len(c) > 4 ? c[4] : 0, len(c) > 5 ? c[5] : 0);
        }
      }
      for (s = [-1, 1]) for (k = [-1, 1]) { translate([s * FACE / 2, k * PL / 6, EP / 2]) sphere(r = BOSSE); translate([k * PL / 6, s * FACE / 2, EP / 2]) sphere(r = BOSSE); }
    }
    if (AIMANTS) for (c = coins()) translate([c[0], c[1], -0.01]) logement_face();
    trous_vis_face();
  }
}

// ⬡ LE BION D'UN MODULE (24.11,  : « plein de modules : leur donner leur armature de bion, pour les transformer en bion et les plug and play
// facilement ») : un plateau au pas de 16 mm (le bion), le module posé dedans (sa taille + 1 mm), un rebord qui le tient, une encoche pour son câble,
// un aimant 4 x 2 dans chaque coin du dessous : il se pose sur une face, une étagère, un autre bion, et s'enlève.
BION = [60, 40, 15];   // la taille du module : longueur, largeur, hauteur (mm)
PAS = 16;
PI = false;   // (24.11) un bion pour un Raspberry Pi (3 B+, 4) : 4 entretoises M2,5 au gabarit 58 x 49, la carte 85 x 56 posée dessus
module bion() {
  L = BION[0] + 1; l = BION[1] + 1; H = min(14, max(5, BION[2] / 2)); M = 3.5;
  X = ceil((L + 2 * M) / PAS) * PAS; Y = ceil((l + 2 * M) / PAS) * PAS;
  difference() {
    translate([-X / 2, -Y / 2, 0]) cube([X, Y, 2 + H]);
    translate([-L / 2, -l / 2, 2]) cube([L, l, H + 1]);                                   // le logement du module
    translate([X / 2 - M - 1, -5, 2]) cube([M + 2, 10, H + 1]);                           // l'encoche du câble
    for (sx = [-1, 1]) for (sy = [-1, 1]) translate([sx * (X / 2 - 4), sy * (Y / 2 - 4), -0.01]) logement_face();   // les aimants
    if (!PI) translate([-L / 2 + 4, -l / 2 + 4, -1]) cube([L - 8, l - 8, 4]);                       // ajouré : moins de matière, l'air passe
  }
  if (PI) for (x = [-29, 29]) for (y = [-24.5, 24.5]) translate([x - 85 / 2 + 3.5 + 29, y, 2]) difference() { cylinder(d = 6, h = 5); translate([0, 0, -0.1]) cylinder(d = 2.7, h = 6); }   // les 4 trous du Pi : à 3,5 mm du bord, 58 x 49
}

module poser(r) { rotate(r) translate([0, 0, COTE / 2 - EP]) children(); }
// ⊞ LE CUBION DÉMONTABLE (27.11,  : « demain je vais me balader et le cubion il est trop gros, 128 mm ça rentre pas dans mon sac ; par contre plein
// de faces et les arêtes, ça rentre ; je veux que tout soit démontable : que les arêtes soient démontables, que les coins soient démontables, et que je
// puisse tout accrocher ensemble facilement ») : l'armature coupée en 8 COINS identiques et 12 ARÊTES identiques. Une feuillure sur les 6 côtés (le
// dessous reçoit aussi une face, ou la base roulante). Une arête porte un tenon carré à chaque bout, qui entre dans la mortaise du coin ; les faces
// (inchangées) posées, leurs aimants serrent le tout. PIECE = "kit-coin" (×8), "kit-arete" (×12), "kit-plateau" (un coin + une arête à plat).
KIT_L = 22;          // un coin couvre 22 mm sur chaque arête (il garde les goussets et les aimants des faces)
TENON = 3;           // le tenon : carré de 3 mm, centré dans le cœur plein de la barre
TENON_L = 9;         // sa longueur
TENON_JEU = 0.3;     // le jeu de la mortaise (à ajuster selon l'imprimante)
TC = COTE / 2 - (BORD + FEUIL) / 2;   // le centre du cœur plein de la barre, sur ses deux axes (entre la feuillure et l'ouverture)
COTES6 = [[0, 0, 0], [90, 0, 0], [-90, 0, 0], [0, 90, 0], [0, -90, 0], [180, 0, 0]];
module armature6() {
  difference() {
    union() {
      difference() {
        translate([-COTE / 2, -COTE / 2, -COTE / 2]) cube(COTE);
        cube([OUV, OUV, COTE + 2], center = true);
        cube([OUV, COTE + 2, OUV], center = true);
        cube([COTE + 2, OUV, OUV], center = true);
      }
      if (AIMANTS) for (r = COTES6) rotate(r) goussets();
    }
    for (r = COTES6) rotate(r) { feuillure(); creux(); if (AIMANTS) logements_armature(); }
  }
}
// le coin +x +y +z, avec ses 3 mortaises (une par arête qui en part)
module kit_coin() {
  difference() {
    intersection() { armature6(); translate([COTE / 2 - KIT_L, COTE / 2 - KIT_L, COTE / 2 - KIT_L]) cube(KIT_L + 1); }
    m = TENON + TENON_JEU;
    translate([COTE / 2 - KIT_L - 0.01, TC - m / 2, TC - m / 2]) cube([TENON_L + 0.5, m, m]);   // l'arête le long de x
    translate([TC - m / 2, COTE / 2 - KIT_L - 0.01, TC - m / 2]) cube([m, TENON_L + 0.5, m]);   // le long de y
    translate([TC - m / 2, TC - m / 2, COTE / 2 - KIT_L - 0.01]) cube([m, m, TENON_L + 0.5]);   // le long de z
  }
}
// l'arête le long de x, en haut à +y +z, avec ses deux tenons
module kit_arete() {
  intersection() { armature6(); translate([-COTE / 2 + KIT_L, COTE / 2 - BORD - 1, COTE / 2 - BORD - 1]) cube([COTE - 2 * KIT_L, BORD + 2, BORD + 2]); }
  for (s = [-1, 1]) translate([s > 0 ? COTE / 2 - KIT_L - 0.01 : -COTE / 2 + KIT_L - TENON_L + 0.01, TC - TENON / 2, TC - TENON / 2]) cube([TENON_L, TENON, TENON]);
}
// ---------- le caisson (27.11.2026, -#3160 « il faut que je fasse un caisson avec le cubion, des faces pour transformer le cubion en caisson
// sonore, comme avec ma basse ») : 3 faces. Le haut-parleur (un 3" : découpe HP_D, 4 vis M3 sur HP_VIS), l'évent (un tube accordé par Helmholtz,
// fb = c/2π · √(S / (V · L')), L' = L + 1,7 · r), les faces pleines (le reste du cube). Le volume d'air : l'intérieur de l'armature, moins le HP et le tube.
// ⚠ un caisson doit être étanche : un joint (mousse adhésive 1-2 mm, ou de la pâte) dans chaque feuillure, et le dessous fermé (l'armature d'une pièce
// est ouverte dessous : une face pleine collée, ou le kit démontable, 6 côtés). Les aimants tiennent les faces ; le joint fait l'étanchéité.
HP_D = 72;          // la découpe du haut-parleur (un 3" courant : 70 à 75 mm ; mesure le tien)
HP_VIS = 83;        // le cercle de ses 4 vis
HP_PROF = 40;       // sa profondeur (il doit tenir dans le cube avec le tube de l'évent)
PORT_D = 18;        // le diamètre intérieur du tube de l'évent
FB = 90;            // l'accord visé (Hz) ; à 128 mm, ~1,2 L : 80-100 Hz pour un 3"
V_AIR = pow(OUV, 3) / 1e9 - 0.00012 - 3.14159265 * pow(PORT_D / 2 + 2, 2) * 1e-9 * 60;   // m³ (l'intérieur, moins le HP ~0,12 L et le tube)
PORT_L = max(10, (pow(343, 2) * 3.14159265 * pow(PORT_D / 2000, 2) / (4 * 3.14159265 * 3.14159265 * FB * FB * V_AIR) - 1.7 * PORT_D / 2000) * 1000);   // mm
echo(str("caisson : ", round(V_AIR * 1e5) / 100, " L d'air, évent Ø", PORT_D, " × ", round(PORT_L), " mm → fb ≈ ", FB, " Hz"));
module caisson_hp() { difference() { plaque(); trou(HP_D); for (k = [0 : 3]) rotate(45 + k * 90) translate([HP_VIS / 2, 0, 0]) trou(3.4); } }
module caisson_event() {
  l = min(PORT_L, OUV - HP_PROF - 8);   // le tube rentre dans le cube ; trop long : on le dit
  if (l < PORT_L) echo(str("△ le tube voudrait ", round(PORT_L), " mm, il en a ", round(l), " : l'accord monte, ou prends un PORT_D plus petit"));
  // la plaque : z 0 (l'intérieur du cube) → EP (dehors) ; le tube descend dans le cube
  difference() { union() { plaque(); translate([0, 0, -(l - EP) + 0.01]) cylinder(d = PORT_D + 4, h = l - EP); }
    translate([0, 0, -l - 1]) cylinder(d = PORT_D, h = l + EP + 2);
    translate([0, 0, EP - 2.99]) cylinder(d1 = PORT_D, d2 = PORT_D + 6, h = 3);   // l'entrée évasée, dehors (moins de souffle)
  }
}
module caisson_pleine() { plaque(); }
module caisson() { color("#3a3050") armature(); color("#e0a64b") poser([0, 0, 0]) caisson_hp(); color("#79d9a2") poser([90, 0, 0]) caisson_event();
  for (c = [[-90, 0, 0], [0, 90, 0], [0, -90, 0]]) color("#a597cf") poser(c) caisson_pleine(); }

if (PIECE == "armature") armature();
else if (PIECE == "caisson-hp") caisson_hp();
else if (PIECE == "caisson-event") caisson_event();
else if (PIECE == "caisson-pleine") caisson_pleine();
else if (PIECE == "caisson") caisson();
else if (PIECE == "kit-coin") translate([0, 0, COTE / 2]) rotate([180, 0, 0]) kit_coin();   // couché sur une face extérieure
else if (PIECE == "kit-arete") translate([0, 0, COTE / 2]) rotate([180, 0, 0]) kit_arete();
else if (PIECE == "kit-plateau") translate([0, 0, COTE / 2]) rotate([180, 0, 0]) { kit_coin(); translate([0, -40, 0]) kit_arete(); }
else if (PIECE == "veroboard") veroboard();
else if (PIECE == "breadboard") breadboard();
else if (PIECE == "boutons") boutons();
else if (PIECE == "connecteurs") connecteurs();
else if (PIECE == "ecran") ecran();
else if (PIECE == "perso") perso();
else if (PIECE == "bion") bion();
else if (PIECE == "face") plaque();   // (30.11) une face pleine, seule
else { color("#3a3050") armature();
  color("#79d9a2") poser([0, 0, 0]) ecran(); color("#a597cf") poser([90, 0, 0]) veroboard(); color("#e0a64b") poser([-90, 0, 0]) breadboard();
  color("#9fd8ff") poser([0, 90, 0]) boutons(); color("#ff8a8a") poser([0, -90, 0]) connecteurs(); }
