-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 29, 2026 at 06:30 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `retro_space`
--

-- --------------------------------------------------------

--
-- Table structure for table `amistades`
--

CREATE TABLE `amistades` (
  `id_amistad` int(11) NOT NULL,
  `id_usuario_solicitud` int(11) NOT NULL,
  `id_usuario_aceptado` int(11) NOT NULL,
  `estado` enum('pendiente','aceptado') NOT NULL,
  `fecha_actualizacion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `amistades`
--

INSERT INTO `amistades` (`id_amistad`, `id_usuario_solicitud`, `id_usuario_aceptado`, `estado`, `fecha_actualizacion`) VALUES
(2, 4, 3, 'aceptado', '2026-11-25 16:24:49'),
(3, 4, 1, 'pendiente', '2026-11-25 16:25:01'),
(12, 9, 8, 'aceptado', '2026-11-26 14:46:49'),
(13, 9, 3, 'aceptado', '2026-11-26 14:46:26');

-- --------------------------------------------------------

--
-- Table structure for table `comentarios`
--

CREATE TABLE `comentarios` (
  `id_comentario` int(11) NOT NULL,
  `id_publicacion` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `contenido` text NOT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `comentarios`
--

INSERT INTO `comentarios` (`id_comentario`, `id_publicacion`, `id_usuario`, `contenido`, `fecha_creacion`) VALUES
(2, 1, 8, 'Esta increible bro', '2026-11-26 06:58:01'),
(3, 5, 3, 'no creo we', '2026-11-26 16:36:51');

-- --------------------------------------------------------

--
-- Table structure for table `perfiles`
--

CREATE TABLE `perfiles` (
  `id_perfil` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `biografia` text DEFAULT NULL,
  `frase_estado` varchar(150) DEFAULT NULL,
  `foto_perfil` varchar(255) NOT NULL DEFAULT '''default_150x150.png''',
  `artista_favorito` varchar(100) DEFAULT NULL,
  `cancion_favorita` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `perfiles`
--

INSERT INTO `perfiles` (`id_perfil`, `id_usuario`, `biografia`, `frase_estado`, `foto_perfil`, `artista_favorito`, `cancion_favorita`) VALUES
(1, 1, '<iframe\r\n  width=\"1\"\r\n  height=\"1\"\r\n  src=\"https://www.youtube-nocookie.com/embed/24MoJivBuRw?autoplay=1&mute=0&loop=1&playlist=24MoJivBuRw\"\r\n  title=\"YouTube Audio\"\r\n  frameborder=\"0\"\r\n  referrerpolicy=\"strict-origin-when-cross-origin\"\r\n  allow=\"autoplay; encrypted-media; picture-in-picture\"\r\n  allowfullscreen>\r\n</iframe>', NULL, '\'default_150x150.png\'', NULL, ''),
(5, 3, '<br>', NULL, 'uploads/perfiles/user_3_1795699476.jpg', NULL, ''),
(6, 4, '<style>\r\n#vinyl-gallery * {\r\nall: unset;\r\n}\r\n\r\n#vinyl-gallery {\r\nall: initial;\r\nwidth: 100%;\r\nheight: 230px;\r\nmargin: 30px 0;\r\ndisplay: flex;\r\nflex-direction: row;\r\nposition: relative;\r\nmargin-left: -6px;\r\n}\r\n\r\n#vinyl-gallery .vinyl {\r\nperspective: 500px !important;\r\nwidth: 18px;\r\ntransition: width 0.5s;\r\n}\r\n\r\n#vinyl-gallery .vinyl:hover {\r\nwidth: 148px;\r\n}\r\n\r\n#vinyl-gallery img {\r\ntransition: transform 0.5s, width 0.5s,\r\nheight 0.5s, margin-top 0.5s;\r\nwidth: 180px;\r\nheight: 180px;\r\ntransform: rotateX(0deg) rotateY(25deg);\r\ntransform-style: preserve-3d;\r\nborder-radius: 4px;\r\nborder: 2px solid rgba(0, 0, 0, 0.1);\r\n}\r\n\r\n#vinyl-gallery .vinyl:hover img {\r\ntransform: rotateX(0deg) rotateY(10deg);\r\nwidth: 188px;\r\nheight: 188px;\r\nmargin-top: -2px;\r\n}\r\n\r\n#vinyl-gallery .title {\r\ndisplay: block;\r\nvisibility: hidden;\r\nposition: absolute;\r\nbottom: 0px;\r\ntext-align: center;\r\nwidth: 100%;\r\npadding-left: 6px;\r\ncolor: #00FF2F;\r\n}\r\n\r\n#vinyl-gallery .vinyl:hover + .title {\r\nvisibility: visible;\r\n}\r\n</style>\r\n</head>\r\n\r\n<body>\r\n\r\n<div id=\"vinyl-gallery\">\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/systemofadown_systemofadown.jpg\">\r\n</div>\r\n<div class=\"title\">System of a Down - System of a Down</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/soundgarden_louderthanlove.jpg\">\r\n</div>\r\n<div class=\"title\">Soundgarden - Louder Than Love</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/soundgarden_badmotorfinger.jpg\">\r\n</div>\r\n<div class=\"title\">Soundgarden - Badmotorfinger</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/sepultura_roots.jpg\">\r\n</div>\r\n<div class=\"title\">Sepultura - Roots</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/scorpions_tokyotapes.jpg\">\r\n</div>\r\n<div class=\"title\">Scorpions - Tokyo Tapes</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/scorpions_animalmagnetism.jpg\">\r\n</div>\r\n<div class=\"title\">Scorpions - Animal Magnetism</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/redsnapper_princeblimey.jpg\">\r\n</div>\r\n<div class=\"title\">Red Snapper - Prince Blimey</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/pearljam_ten.jpg\">\r\n</div>\r\n<div class=\"title\">Pearl Jam - Ten</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/obliteration_nekropsalms.jpg\">\r\n</div>\r\n<div class=\"title\">Obliteration - Nekropsalms</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/nirvana_nevermind.jpg\">\r\n</div>\r\n<div class=\"title\">Nirvana - Nevermind</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/judaspriest_painkiller.jpg\">\r\n</div>\r\n<div class=\"title\">Judas Priest - Painkiller</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/deftones_whitepony.jpg\">\r\n</div>\r\n<div class=\"title\">Deftones - White Pony</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/deftones_gore.jpg\">\r\n</div>\r\n<div class=\"title\">Deftones - Gore</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/deftones_aroundthefur.jpg\">\r\n</div>\r\n<div class=\"title\">Deftones - Around the Fur</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/deftones_adrenaline.jpg\">\r\n</div>\r\n<div class=\"title\">Deftones - Adrenaline</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/death_human.jpg\">\r\n</div>\r\n<div class=\"title\">Death - Human</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/blacksabbath_paranoid.jpg\">\r\n</div>\r\n<div class=\"title\">Black Sabbath - Paranoid</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/aliceinchains_mtvunplugged.jpg\">\r\n</div>\r\n<div class=\"title\">Alice in Chains - MTV Unplugged</div>\r\n\r\n<div class=\"vinyl\">\r\n<img src=\"https://static.kazimariusz.com/asset/albumcover/aliceinchains_dirt.jpg\">\r\n</div>\r\n<div class=\"title\">Alice in Chains - Dirt</div>\r\n\r\n</div>', NULL, '\'default_150x150.png\'', NULL, ''),
(17, 6, '<iframe src=\"https://open.spotify.com/embed/playlist/2r4I72l6BN4PSH5hDVwEY7?utm_source=generator\" width=\"100%\" height=\"380\" frameborder=\"0\" allowfullscreen=\"\" allow=\"autoplay; clipboard-write; encrypted-media; fullscreen; picture-in-picture\"></iframe>\r\n\r\n<img src=\"https://i.ibb.co/4RrKGm3/image0.gif\"/><br>\r\n\r\n<img src=\"https://64.media.tumblr.com/3ad830e9d6f47b6dee573a26d3190268/68fc51410d4c1c6a-db/s250x400/c472161197b8f10c6442f9f2ac00d8b104f90d70.gifv\"/><br>\r\n\r\n\r\n<img src=\"https://images-wixmp-ed30a86b8c4ca887773594c2.wixmp.com/f/cf2836cb-5893-4a6c-b156-5a89d94fc721/dcdm28g-8b60c104-24c2-4c3e-b3a4-4ee9ae36381b.gif?token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJ1cm46YXBwOjdlMGQxODg5ODIyNjQzNzNhNWYwZDQxNWVhMGQyNmUwIiwiaXNzIjoidXJuOmFwcDo3ZTBkMTg4OTgyMjY0MzczYTVmMGQ0MTVlYTBkMjZlMCIsIm9iaiI6W1t7InBhdGgiOiJcL2ZcL2NmMjgzNmNiLTU4OTMtNGE2Yy1iMTU2LTVhODlkOTRmYzcyMVwvZGNkbTI4Zy04YjYwYzEwNC0yNGMyLTRjM2UtYjNhNC00ZWU5YWUzNjM4MWIuZ2lmIn1dXSwiYXVkIjpbInVybjpzZXJ2aWNlOmZpbGUuZG93bmxvYWQiXX0.MPMOmKEjv-08jjH3iFzIBKtyljhUYOpTHJRi5jGLkU8\"/>\r\n\r\n\r\n\r\n<style>\r\n    #vinyl-gallery * {\r\n      all: unset;\r\n    }\r\n\r\n    #vinyl-gallery {\r\n      all: initial;\r\n      width: 100%;\r\n      height: 230px;\r\n      margin: 30px 0;\r\n      display: flex;\r\n      flex-direction: row;\r\n      position: relative;\r\n      margin-left: -6px;\r\n    }\r\n\r\n    #vinyl-gallery .vinyl {\r\n      perspective: 500px !important;\r\n      width: 18px;\r\n      transition: width 0.5s;\r\n    }\r\n\r\n    #vinyl-gallery .vinyl:hover {\r\n      width: 148px;\r\n    }\r\n\r\n    #vinyl-gallery img {\r\n      transition: transform 0.5s, width 0.5s,\r\n                  height 0.5s, margin-top 0.5s;\r\n      width: 180px;\r\n      height: 180px;\r\n      transform: rotateX(0deg) rotateY(25deg);\r\n      transform-style: preserve-3d;\r\n      border-radius: 4px;\r\n      border: 2px solid rgba(0, 0, 0, 0.1);\r\n    }\r\n\r\n    #vinyl-gallery .vinyl:hover img {\r\n      transform: rotateX(0deg) rotateY(10deg);\r\n      width: 188px;\r\n      height: 188px;\r\n      margin-top: -2px;\r\n    }\r\n\r\n    #vinyl-gallery .title {\r\n      display: block;\r\n      visibility: hidden;\r\n      position: absolute;\r\n      bottom: 0px;\r\n      text-align: center;\r\n      width: 100%;\r\n      padding-left: 6px;\r\ncolor: #00FF2F;\r\n    }\r\n\r\n    #vinyl-gallery .vinyl:hover + .title {\r\n      visibility: visible;\r\n    }\r\n  </style>\r\n</head>\r\n\r\n<body>\r\n\r\n  <div id=\"vinyl-gallery\">\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://m.media-amazon.com/images/I/81WtBMyGKqL.jpg\">\r\n    </div>\r\n    <div class=\"title\">Kanye west - Ye</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ1g5tMnajQgfNFtBTXTVbR5pl45ONh4hlS3o7C0IimmZxsBd1edWAxgJUe&s=10\">\r\n    </div>\r\n    <div class=\"title\">Treintisiete - Lonely (Remix)</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcST5vL_xSvvlWrnqF6d0ZKCiAdyOiPldjRN4Gu7hmlO0w&s\">\r\n    </div>\r\n    <div class=\"title\">Kanye west - Yeezus</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQu8aFnKbrg0ScafMw2JwzHa3rWuQg5_dMAQgDf3BbM-A&s=10\">\r\n    </div>\r\n    <div class=\"title\">Tyler the creator - Chromakopia</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTijOgmrRAcN2nKvqNxe6Ju9wI7ojFX0B1pIPWdyJ2IL1aIqU3dwD1OS5Q&s=10\">\r\n    </div>\r\n    <div class=\"title\">Tyler the creator - Igor</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://i.scdn.co/image/ab67616d0000b2733c839f0d3905099ed97a5bd1\">\r\n    </div>\r\n    <div class=\"title\">Me pongo hasta la madre porque estoy hasta la madre - Chingadazo de kung fu</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://i.scdn.co/image/ab67616d0000b27398ea0e689c91f8fea726d9bb\">\r\n    </div>\r\n    <div class=\"title\">Playboi carti - Whole lotta red</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYbJ5Y93xc-6KgdPwfgnkTc_i2ud6fUxedONFbrv4qkbHCuBb3tMXO_JI&s=10\">\r\n    </div>\r\n    <div class=\"title\">Tainy - Data</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://i.scdn.co/image/ab67616d0000b2730a3c80b9e4890aec3f419e51\">\r\n    </div>\r\n    <div class=\"title\">Xosa - La perrera vol.1</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://i.scdn.co/image/ab67616d0000b273970e8c839e379f3c4c20cc6b\">\r\n    </div>\r\n    <div class=\"title\">Pxndx - Arroz con leche</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://i.scdn.co/image/ab67616d0000b27361c0d04269094ca9dfbdd91d\">\r\n    </div>\r\n    <div class=\"title\">La obsesion vol.1 - La obsesion factory</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://cdn-images.dzcdn.net/images/cover/201983bc07578a0e374c993c91013533/0x1900-000000-80-0-0.jpg\">\r\n    </div>\r\n    <div class=\"title\">Nujabes - Luv(sic) Hexalogy</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_BW7BVF4xA4Zo2E6FD4CSyo1OGTLbWBHgghD4G-HC8O0FAPaubVoowz0a&s=10\">\r\n    </div>\r\n    <div class=\"title\">Natanael cano - Natamontana</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://i.scdn.co/image/ab67616d0000b273c2d6786657085396a556e826\">\r\n    </div>\r\n    <div class=\"title\">Pxndx - Amantes sunt amentes</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://i.scdn.co/image/ab67616d0000b2738e8618b7726bb9d540200292\">\r\n    </div>\r\n    <div class=\"title\">Pxndx - Para ti con desprecio</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://i.scdn.co/image/ab67616d0000b273d080d25abd2e9bc24c1ace84\">\r\n    </div>\r\n    <div class=\"title\">How to no melody - Lil darkie</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://i.scdn.co/image/ab67616d0000b2732fb583ed96f8f35cbf2897ba\">\r\n    </div>\r\n    <div class=\"title\">Peso pluma - Genesis</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://i.scdn.co/image/ab67616d0000b2732690127e1d6cd0aa35cc353b\">\r\n    </div>\r\n    <div class=\"title\">Peso Pluma - Exodo</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://i.scdn.co/image/ab67616d0000b2737a0ecee732c837ade3cc06a8\">\r\n    </div>\r\n    <div class=\"title\">Pekoritas mix - Denna la porri</div>\r\n\r\n  </div>\r\n\r\n<style>* {cursor: url(https://cur.cursors-4u.net/holidays/hol-4/hol338.cur), auto !important;}</style><a href=\"https://www.cursors-4u.com/cursor/2009/10/14/tiny-skull-crossbones.html\" target=\"_blank\" title=\"Tiny Skull Crossbones\"><img src=\"https://cur.cursors-4u.net/cursor.png\" alt=\"Tiny Skull Crossbones\" style=\"position:absolute; top: 0px; right: 0px;\"/></a>\r\n\r\n<style>\r\n/* the image displayed ! place an url inside the parentheses. */\r\n    :root {\r\n    --image: url(https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSZfnT5uZwAh7x730ko6bdzYVgAoeyPc-_cMkdtyp9IPQ&s=10);\r\n}\r\n/* wall of code itself ! */\r\n#dokia a:hover{background:transparent!important;}#dokia *{text-shadow:none;}#dokia #keyboard p{margin:0px!important;}#front:after,#front:before{width:7px;background:#2b2442;top:-3px;outline:black solid 2px;content:\"\";display:block}#front,#topscreen{width:calc(100% - 10px)}#keyboard,.openphone{z-index:999;position:absolute}#keyboard,.openopen:not(:target){visibility:hidden}#keyboard,#topscreen{background:linear-gradient(30deg,var(--dokiasteel) 40%,var(--dokiablue) 200%);outline:2px solid var(--dokiablue);transform:perspective(300px) rotateX(10deg) scale(.95);box-shadow:2px 3px 5px 3px #000}#front .labelidk:before,.screenframe:before{height:20px;background:url(data:image/png;base64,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) center/contain no-repeat}:root{--dokiablue:#040011;--dokiasteel:#323238}#dokia{z-index:999999;box-sizing:border-box;width:100px;height:340px;position:fixed;bottom:20px;right:40px;display:flex;flex-direction:column;justify-content:flex-end;align-items:center;color:red;gap:10px;border-radius:30px}#dokia *{box-sizing:content-box}#front{height:165px;margin-bottom:2px;background:#fff;border-radius:5px 5px 30px 30px;box-shadow:2px 3px 5px 3px #000,0 40px 20px -2px var(--dokiablue) inset,0 -2px 5px 2px var(--dokiablue) inset;outline:2px solid var(--dokiablue);border:3px solid #fff;position:relative;transform:perspective(300px) rotateX(10deg) scale(.95);transform-origin:top center;visibility:visible}#front:before{height:20px;position:absolute;left:-3px;border:2px solid #fff;border-bottom:1px solid #fff;border-radius:5px 0 0 2px;box-shadow:0 12px 6px -4px #fff inset,2px 3px 0 0 #fff}#front:after{height:20px;position:absolute;right:-3px;border:2px solid #fff;border-bottom:1px solid #fff;border-radius:0 5px 2px 0;box-shadow:0 12px 6px -4px #fff inset,-2px 3px 0 0 #fff}#front .labelidk{height:82%;width:82%;margin:auto;border-radius:0 0 30px 30px;border:1px solid #fff;border-top:5px solid var(--dokiablue);box-shadow:0 10px 5px -5px rgba(255,255,255,.522) inset;background:var(--dokiablue);position:relative;top:-6px;z-index:2}#front .labelidk:after,#front .labelidk:before,#topscreen:before{position:absolute;left:0;right:0}#front .labelidk:before{content:\"\";display:block;top:0;bottom:50px;margin:auto;width:44px}#front .labelidk:after,.screenframe:before{width:45px;display:block;content:\"\";margin:auto}#front .labelidk:after{top:0;bottom:20px;height:4px;background:#cb0c2d;border-radius:5px;border:1px inset #a9a9a9;box-shadow:-1px 1px 2px var(--dokiablue) inset}#topscreen{height:150px;border-radius:30px 30px 5px 5px;border-top:2px solid gray;border-right:1px solid gray;border-bottom:2px solid #1f1f23;border-left:1px solid #1f1f23;position:relative;transform-origin:top center;z-index:99999}#topscreen:before{content:\"_\";top:10px;margin:auto;color:transparent;text-shadow:0 -3px 0 #000;font-family:arial;white-space:nowrap;font-size:10px;text-align:left;text-indent:13px;line-height:0;background:#fff;border-radius:5px;display:block;width:20px;height:3px;border:2px solid gray;box-shadow:0 3px 2px #d3d3d3 inset;outline:white solid 1px}.openopen:target{visibility:visible}:has(:target:is(#topscreen)) #front{visibility:hidden}:has(:target:is(#topscreen)) #keyboard{visibility:visible}#antenna{width:13px;height:48px;background:var(--dokiasteel);position:absolute!important;bottom:172px;right:12px;border-radius:5px 5px 0;box-shadow:2px 3px 5px 3px #000,0 -10px 10px -10px #fff inset,0 10px 10px -6px #fff inset,0 20px 20px 0 var(--dokiablue) inset;outline:2px solid var(--dokiablue);border:2px solid var(--dokiasteel);transform:perspective(150px) rotateX(40deg);z-index:-1}.openphone{display:block;height:103%;background:0 0;width:106%;top:-6px;right:-3px;margin:0;padding:0;text-decoration:none;border-radius:0 0 30px 30px}#keyboard{height:165px;margin-bottom:4px;width:calc(100% - 8px);border-radius:5px 5px 30px 30px;border:2px solid #1f1f23;transform-origin:top center}.screenframe{width:88%;height:80%;background:var(--dokiablue);margin:30px auto;border-radius:20px 20px 15px 15px;box-shadow:3px 0 15px -5px #4e4e5a inset;border-inline:1px inset var(--dokiasteel)}.screenframe:before{padding-top:10px;text-align:center}.screenframe p{background:#000;box-shadow:2px -2px 10px rgba(255,255,255,.8) inset;width:63px;height:68px;border:1px outset gray;margin:auto!important;padding:2px;border-radius:5px}.screenframe img{width:100%!important;height:100%!important;object-fit:cover;border-radius:2px;position:relative}.screenframe img::before{content:\"\";position:absolute;top:0;left:0;bottom:0;right:0;height:100%;width:100%;background:url(https://images2.imgbox.com/90/69/pI2sVOjT_o.png) center center/contain no-repeat #fff}.screenframe:after{display:block;position:relative;content:\"\";width:92%;margin:auto;height:10px;background:var(--dokiasteel);bottom:-5px;border-radius:8px 8px 0 0;border-bottom:solid var(--dokiablue) 8px;outline:black solid 1px}.divisorsor:after,.divisorsor:before{content:\"\";width:10px;height:20px;background:#2b2442;top:-3px;border-bottom:1px solid #000;position:absolute;outline:black solid 1px;display:block}.divisorsor{width:100%;height:5px;border-bottom:solid var(--dokiablue) 12px}.divisorsor:before{left:-3px;border:1px solid #000;border-radius:5px 0 0 2px;box-shadow:0 12px 6px -4px #fff inset,1px 6px 0 0 var(--dokiablue)}.divisorsor:after{right:-3px;border:1px solid #000;border-radius:0 5px 2px 0;box-shadow:0 12px 6px -4px #fff inset,-1px 6px 0 0 var(--dokiablue)}#dokia .screenframe img{content:var(--image)}.sillyring{height:32px;width:44px;background:linear-gradient(40deg,#fff 0,#282828 40%,#fff 60%,#fff 100%);outline:black solid 1px;border:1px solid #fff;border-radius:20px;margin:33px auto;padding:6px;position:absolute;inset:0}.sillyring div{width:95%;height:calc(95% - 8px);border-top:1px solid #fff;background:linear-gradient(30deg,var(--dokiablue) 50%,#fff 120%);border-radius:14px;padding-top:10px}.sillyring div span{display:block;width:calc(60% - 10px);height:50%;margin:auto;background:silver;border-radius:4px;outline:gray solid 3px;box-shadow:-1px 1px 1px 1px #000 inset,0 0 0 3.5px #fff}.decoratione{width:105%;max-width:105%!important;height:30px;background:0 0;position:absolute;margin-top:9px;left:-2px;border-top:1px solid var(--dokiablue);border-bottom:2px solid var(--dokiablue);text-align:center;white-space:nowrap;word-spacing:35px;font-size:26px!important;font-weight:700;color:#599399}.decoratione p:last-child:first-letter{color:#1d6145}.decoratione p{text-shadow:none!important;position:relative;margin:0!important;line-height:30px;font-family:arial;font-size:26px!important}.decoratione p:last-child{line-height:30px;color:#893728}.decoratione p:last-child:after{content:\".\";font-size:15px;position:absolute;right:10px;bottom:2px}.decoratione p:last-child:before{content:\"O\";font-size:7px;position:absolute;right:6px;bottom:7px}.rowrowro{width:90%;margin:auto auto 3px;height:11px;background:#fff;display:flex;padding:1px;padding-inline:2px;border-radius:5px 5px 10px 10px;outline:black solid 1px}.rowrowro#thefirsty{margin-top:70px;padding-top:2px}.rowrowro p{width:20px;background:var(--dokiasteel);display:inline-block;flex:1;margin:0!important;text-align:center;color:#fff;font-family:Calibri;font-size:8px!important;line-height:6px;box-shadow:0 1px 2px #000 inset}.rowrowro:nth-child(4) p:first-child:after{content:\" o_o\";color:#fff;font-size:5px;letter-spacing:-1px;margin-left:3px}.rowrowro:nth-child(4) p:nth-child(2):after{content:\" abc\";color:#fff;font-size:5px;margin-left:3px}.rowrowro:nth-child(4) p:last-child:before{content:\"def \";color:#fff;font-size:5px;margin-right:3px}.rowrowro:nth-child(5) p:first-child:after{content:\" ghi\";color:#fff;font-size:5px;margin-left:3px}.rowrowro:nth-child(5) p:nth-child(2):after{content:\" jkl\";color:#fff;font-size:5px;margin-left:3px}.rowrowro:nth-child(5) p:last-child:before{content:\"mno \";color:#fff;font-size:5px;margin-right:3px}.rowrowro:nth-child(6) p:first-child:after{content:\"pqrs\";color:#fff;font-size:5px}.rowrowro:nth-child(6) p:nth-child(2):after{content:\" tuv\";color:#fff;font-size:5px;margin-left:3px}.rowrowro:nth-child(6) p:last-child:before{content:\"wxyz \";color:#fff;font-size:5px;margin-right:2px}.rowrowro:nth-child(7) p:first-child:after{content:\" +\";color:#fff;font-size:5px;margin-left:1px}.rowrowro:nth-child(7) p:nth-child(2):after{display:inline-block;content:\"⏘\";color:#fff;font-size:5px;margin-left:3px;transform:translateY(1px)}.rowrowro:nth-child(7) p:last-child:before{content:\"⌂ \";color:#fff;font-size:4px;margin-right:3px}.rowrowro p:nth-child(2){border-radius:0;border:1px solid var(--dokiablue);border-block:2px solid var(--dokiablue)}.rowrowro p:first-child{border-radius:5px 0 0 10px;border:2px solid var(--dokiablue);border-right:0px solid var(--dokiablue)}.rowrowro p:last-child{border-radius:0 5px 10px 0;border:2px solid var(--dokiablue);border-left:0 solid var(--dokiablue)}#keyboard:after{content:\"ˊˋ\";display:block;color:var(--dokiasteel);text-align:left;width:100%;margin-top:-27px;font-family:Arial;font-size:35px!important;transform:scale(-1) translateX(6px);letter-spacing:55px;text-shadow:0 0 1px var(--dokiablue),0 0 1px var(--dokiablue),0 0 1px var(--dokiablue),0 0 1px var(--dokiablue),0 0 1px var(--dokiablue),0 0 1px var(--dokiablue),0 0 1px var(--dokiablue)}</style><div id=\"dokia\"><div class=\"openopen\" id=\"topscreen\"><a class=\"openphone\" href=\"#front\"></a><div class=\"screenframe\"><p><img src=\"\"/></p></div></div><div id=\"keyboard\"><div class=\"divisorsor\"></div><a class=\"openphone\" href=\"#front\"></a><div class=\"decoratione\"><p>◜ ◝</p><p>◟ ◞</p></div><div class=\"rowrowro\" id=\"thefirsty\"><p>1</p><p>2</p><p>3</p></div><div class=\"rowrowro\"><p>4</p><p>5</p><p>6</p></div><div class=\"rowrowro\"><p>7</p><p>8</p><p>9</p></div><div class=\"rowrowro\"><p>*</p><p>0</p><p>#</p></div><div class=\"sillyring\"><div><span></span></div></div></div><div class=\"openopen\" id=\"front\"><a class=\"openphone\" href=\"#topscreen\"></a><div class=\"labelidk\"></div></div><div id=\"antenna\"></div></div>\r\n\r\n<div style=\"float:  ; max-height: 200px; position: fixed; left: 25px; top: 6px; z-index: 300;\">\r\n<img src=\"https://images-wixmp-ed30a86b8c4ca887773594c2.wixmp.com/f/6db176ea-43fc-419e-b786-5bb3ee833976/dfsuidv-f361029c-28de-4513-8027-5f40cefc2041.gif?token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJ1cm46YXBwOjdlMGQxODg5ODIyNjQzNzNhNWYwZDQxNWVhMGQyNmUwIiwiaXNzIjoidXJuOmFwcDo3ZTBkMTg4OTgyMjY0MzczYTVmMGQ0MTVlYTBkMjZlMCIsIm9iaiI6W1t7InBhdGgiOiJcL2ZcLzZkYjE3NmVhLTQzZmMtNDE5ZS1iNzg2LTViYjNlZTgzMzk3NlwvZGZzdWlkdi1mMzYxMDI5Yy0yOGRlLTQ1MTMtODAyNy01ZjQwY2VmYzIwNDEuZ2lmIn1dXSwiYXVkIjpbInVybjpzZXJ2aWNlOmZpbGUuZG93bmxvYWQiXX0.rOaby85vduQbVrm777A1EzZwKmy6L_NpBYE0hpFHF74\" height=\"360\"/></div>\r\n<style></style>\r\n\r\n\r\n<div style=\"float:  ; max-height: 400px; position: fixed; left: 1px; bottom: 9px; z-index: 200;\">\r\n<img src=\"https://i.pinimg.com/originals/fd/b9/04/fdb904a449209df5f9525cdbf73b6789.gif\" width=\"300\" height=\"300\"/></div>\r\n\r\n<div style=\"float:  ; max-height: 400px; position: fixed; right: 1px; top: 9px; z-index: 200;\">\r\n<img src=\"https://i.pinimg.com/originals/21/8f/17/218f17a8bb4c331e249ece1b02b27efa.gif\" width=\"300\" height=\"300\"/></div>\r\n\r\n\r\n<style>\r\n\r\ntable, th, td {\r\n  border: 1px solid pink;\r\n}\r\n\r\nbody\r\n        {background: url(\"https://i.pinimg.com/originals/90/aa/c3/90aac31c0d76c5a82f78a9be540321fa.gif\")\r\n        no-repeat fixed; background-size: cover;\r\n     }\r\n\r\n\r\n:root {\r\n  --topic1: \"Intro\";\r\n  --topic2: \"🎵\";\r\n  --topic3: \"Movies/TV Shows\";\r\n  --topic4: \"Things I like\";\r\n  --topic5: \"Books/Writers\";\r\n  --topic6: \"Misc\";\r\n\r\n }\r\n\r\n.table-section:not(:last-child) .details-table tr td:first-child p{color:transparent !important;text-shadow: none !important;letter-spacing: -100px;}\r\n\r\n.details-table tr td:first-child p::after{\r\n  color:var(--links) !important;\r\n  letter-spacing:normal !important;\r\n   text-shadow: 2px 2px plum !important;\r\n   filter: brightness(95%) !important;\r\n}\r\n.table-section:not(:last-child) .details-table tr:nth-child(1) td:first-child p::after{\r\n  content: var(--topic1);\r\n}\r\n.table-section:not(:last-child) .details-table tr:nth-child(2) td:first-child p::after{\r\n  content: var(--topic2);\r\n}\r\n.table-section:not(:last-child) .details-table tr:nth-child(3) td:first-child p::after{\r\n  content: var(--topic3);\r\n}\r\n.table-section:not(:last-child) .details-table tr:nth-child(4) td:first-child p::after{\r\n  content: var(--topic4);\r\n}\r\n.table-section:not(:last-child) .details-table tr:nth-child(5) td:first-child p::after{\r\n  content: var(--topic5);\r\n}\r\n.table-section:not(:last-child) .details-table tr:nth-child(6) td:first-child p::after{\r\n  content: var(--topic6);\r\n}\r\n\r\n\r\n\r\n.profile .contact,\r\n    .profile .url-info,\r\n    .profile .table-section,\r\n    .home-actions {\r\n        border: green none;\r\n    }\r\n\r\n    table.details-table {\r\n        border-collapse: collapse;\r\n    }\r\n\r\n    table.details-table td {\r\n        background-color: transparent !important;\r\n    }\r\n\r\n    a.ditto-link {\r\n        display: block;\r\n        margin: 10px 0;\r\n        color: #cc3e3e;\r\n        font-size: 1.4rem;\r\n        font-weight: bold;\r\n        animation: blinker 1s linear infinite;\r\n    }\r\n\r\n    .profile-pic {\r\n        border-radius: 500px;\r\n        overflow: hidden;\r\n    }\r\n\r\n    .heading {\r\n        padding: 5px 0 !important;\r\n        margin-top: 15px;\r\n        margin-bottom: 10px;\r\n        background-color: transparent !important;\r\n        color: #2a2a2a !important;\r\n        border-bottom: 2px solid;\r\n    }\r\n\r\n   \r\n\r\n    .container {\r\n        border-radius: 15px 15px 0 0;\r\n        overflow: hidden;\r\n        margin-top: 30px;\r\n        padding: 10px;\r\n    }\r\n\r\n    footer {\r\n        border-radius: 15px;\r\n        background: rgba(255, 255, 255, 0.94) !important;\r\n        display: block !important;\r\n    }\r\n\r\n    table.comments-table td {\r\n        background-color: !important;\r\n    }\r\n\r\n    .comments-table td:first-child img {\r\n        width: 80px;\r\n        border-radius: 500px;\r\n    }\r\n\r\n    .profile .friends .person img {\r\n        border-radius: 500px;\r\n    }\r\n\r\n    .blog-preview p {\r\n        font-size: 1.4rem;\r\n    }\r\n\r\nnav {\r\n  overflow-x: hidden;\r\n  position: relative;\r\n}\r\n\r\nnav .top {\r\n  background: transparent;\r\n}\r\n\r\nnav .links {\r\n  background: rgba(0, 0, 0, 0.3);\r\n}\r\n\r\nnav { background-image: url(); }\r\n\r\n\r\nMain      {background: url(\"\")\r\n        no-repeat fixed; background-size: cover;\r\n     }\r\n\r\n:root {\r\n        --logo-blue: ;\r\n        --darker-blue: lavender;\r\n        --lighter-blue: thistle;\r\n        --even-lighter-blue: plum ;\r\n        --lightest-blue:   ;\r\n        --dark-orange: plum;\r\n        --light-orange: ;\r\n        --even-lighter-orange: ;\r\n        --green: thistle;\r\n    }\r\n\r\n\r\n\r\n\r\n\r\nmain {\r\n  background-color: transparent;\r\n  color: white;\r\n}\r\n h1, h2, h3, h4 {color: lavender;}\r\n\r\nbody { \r\n\r\nfont-family: cursive;\r\n\r\n\r\n</style>\r\n\r\n<style>\r\n\r\n\r\n.online{content:url(http://www.myspacegens.com/images/online_now/111.gif)\r\n\r\n</style>\r\n\r\n<style>\r\n\r\n\r\nbody > div.container > main > div > div.col.w-40.left > div.contact > div.inner > div > div > a { visibility: hidden; }\r\n\r\nbody > div.container > main > div > div.col.w-40.left > div.contact > div.inner { margin: 0px; margin-top: 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; }\r\n\r\nbody > div.container > main > div > div.col.w-40.left > div.contact > div.inner > div:nth-child(1) > div:nth-child(1) > a { content:url(\"https://media0.giphy.com/media/JmJ7MYgxbHXputuQP1/giphy.gif\"); visibility: visible; height: 30px; width: 32px; }\r\n\r\nbody > div.container > main > div > div.col.w-40.left > div.contact > div.inner > div:nth-child(1) > div:nth-child(2) > a { content: url(\"https://thumbs.gfycat.com/LightImpassionedAsiaticlesserfreshwaterclam-max-1mb.gif\"); visibility: visible; height: 30px; width: 32px; }\r\n\r\nbody > div.container > main > div > div.col.w-40.left > div.contact > div.inner > div:nth-child(2) > div:nth-child(1) > a { content: url(\"https://media.tenor.com/images/46844c12192e83cf6473672d553bf521/tenor.gif\"); visibility: visible; height: 20px; width: 32px; }\r\n\r\nbody > div.container > main > div > div.col.w-40.left > div.contact > div.inner > div:nth-child(2) > div:nth-child(2) > a { content: url(\"https://icons.iconarchive.com/icons/graphicloads/100-flat-2/256/arrow-forward-icon.png\"); visibility: visible; height: 20px; width: 32px; }\r\n\r\nbody > div.container > main > div > div.col.w-40.left > div.contact > div.inner > div:nth-child(3) > div:nth-child(1) > a { content: url(\"https://i.pinimg.com/originals/df/d0/b0/dfd0b0f00a35b820aa28aa22e3c2782f.gif\"); visibility: visible; height: 30px; width: 32px; }\r\n\r\nbody > div.container > main > div > div.col.w-40.left > div.contact > div.inner > div:nth-child(3) > div:nth-child(2) > a { content: url(\"https://i.pinimg.com/originals/55/ca/e6/55cae6d9b3d5006301071f23c285e813.gif\"); visibility: visible; height: 30px; width: 32px; }\r\n\r\nbody > div.container > main > div > div.col.w-40.left > div.contact > div.inner > div:nth-child(4) > div:nth-child(1) > a { content: url(\"https://media.tenor.com/images/1170597818a37a7c6e3e1d4baeb6e2eb/tenor.gif\"); visibility: visible; height: 30px; width: 32px; }\r\n\r\nbody > div.container > main > div > div.col.w-40.left > div.contact > div.inner > div:nth-child(4) > div:nth-child(2) > a { content: url(\"https://media4.giphy.com/media/l46CpEQZ8G9M7OP0k/giphy.gif\"); visibility: visible; height: 30px; width: 32px; }\r\n\r\n#comments > div.inner > table > tbody > tr > td > p.report > a { visibility: hidden; }\r\n#comments > div.inner > table > tbody > tr > td > p.report > a { content: url(\"http://www.fillster.com/images/icons/116k.gif\"); visibility: visible; height: 30px; width: 32px; float: right; }\r\n</style>', NULL, 'uploads/perfiles/user_6_1795699105.jpg', 'Kanye west', 'Violent Crimes'),
(43, 7, '<style>\r\n        .image-container {\r\n            display: inline-block;\r\n            position: relative;\r\n        }\r\n        .image, .gif {\r\n            max-width: 100%;\r\n            height: auto;\r\n        }\r\n        .gif {\r\n            display: none;\r\n        }\r\n        .image-container:hover .image {\r\n            display: none;\r\n        }\r\n        .image-container:hover .gif {\r\n            display: inline;\r\n        }\r\n    </style>\r\n<div class=\"image-container\">  \r\n<img class=\"image\" src=\"https://i.ibb.co/mRHTbrS/descarga.png\" alt=\"dance-cat-png\"/>\r\n<img class=\"gif\" src=\"https://i.pinimg.com/originals/96/2e/bf/962ebfa1d3757c9cbcfe03fac888e12a.gif\" alt=\"GIF\"/>\r\n\r\n</div>', NULL, 'uploads/perfiles/user_7_1795675039.jpg', 'Taylor Swift', 'Pilates'),
(85, 8, '<iframe\r\n  width=\"1\"\r\n  height=\"1\"\r\n  src=\"https://www.youtube-nocookie.com/embed/fxbA5oB3oeo?autoplay=1&mute=0&loop=1&playlist=fxbA5oB3oeo&start=21\"\r\n  title=\"YouTube Audio\"\r\n  frameborder=\"0\"\r\n  referrerpolicy=\"strict-origin-when-cross-origin\"\r\n  allow=\"autoplay; encrypted-media; picture-in-picture\"\r\n  allowfullscreen>\r\n</iframe>\r\n<style>', NULL, 'uploads/perfiles/user_8_1795676164.jpg', NULL, ''),
(93, 9, NULL, NULL, 'uploads/perfiles/user_9_1795702065.jpg', 'Los pikadientes de caborca', 'Macorina Pon Pon');

-- --------------------------------------------------------

--
-- Table structure for table `publicaciones`
--

CREATE TABLE `publicaciones` (
  `id_publicacion` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `titulo` varchar(100) NOT NULL,
  `contenido` text NOT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `publicaciones`
--

INSERT INTO `publicaciones` (`id_publicacion`, `id_usuario`, `titulo`, `contenido`, `fecha_creacion`) VALUES
(1, 1, 'Amigos he descubierto algo impresionante', 'con este script puedes personalizar increiblemente tu perfil                  \r\n<style>\r\n    #vinyl-gallery * {\r\n      all: unset;\r\n    }\r\n\r\n    #vinyl-gallery {\r\n      all: initial;\r\n      width: 100%;\r\n      height: 230px;\r\n      margin: 30px 0;\r\n      display: flex;\r\n      flex-direction: row;\r\n      position: relative;\r\n      margin-left: -6px;\r\n    }\r\n\r\n    #vinyl-gallery .vinyl {\r\n      perspective: 500px !important;\r\n      width: 18px;\r\n      transition: width 0.5s;\r\n    }\r\n\r\n    #vinyl-gallery .vinyl:hover {\r\n      width: 148px;\r\n    }\r\n\r\n    #vinyl-gallery img {\r\n      transition: transform 0.5s, width 0.5s,\r\n                  height 0.5s, margin-top 0.5s;\r\n      width: 180px;\r\n      height: 180px;\r\n      transform: rotateX(0deg) rotateY(25deg);\r\n      transform-style: preserve-3d;\r\n      border-radius: 4px;\r\n      border: 2px solid rgba(0, 0, 0, 0.1);\r\n    }\r\n\r\n    #vinyl-gallery .vinyl:hover img {\r\n      transform: rotateX(0deg) rotateY(10deg);\r\n      width: 188px;\r\n      height: 188px;\r\n      margin-top: -2px;\r\n    }\r\n\r\n    #vinyl-gallery .title {\r\n      display: block;\r\n      visibility: hidden;\r\n      position: absolute;\r\n      bottom: 0px;\r\n      text-align: center;\r\n      width: 100%;\r\n      padding-left: 6px;\r\ncolor: #00FF2F;\r\n    }\r\n\r\n    #vinyl-gallery .vinyl:hover + .title {\r\n      visibility: visible;\r\n    }\r\n  </style>\r\n</head>\r\n\r\n<body>\r\n\r\n  <div id=\"vinyl-gallery\">\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/systemofadown_systemofadown.jpg\">\r\n    </div>\r\n    <div class=\"title\">System of a Down - System of a Down</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/soundgarden_louderthanlove.jpg\">\r\n    </div>\r\n    <div class=\"title\">Soundgarden - Louder Than Love</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/soundgarden_badmotorfinger.jpg\">\r\n    </div>\r\n    <div class=\"title\">Soundgarden - Badmotorfinger</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/sepultura_roots.jpg\">\r\n    </div>\r\n    <div class=\"title\">Sepultura - Roots</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/scorpions_tokyotapes.jpg\">\r\n    </div>\r\n    <div class=\"title\">Scorpions - Tokyo Tapes</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/scorpions_animalmagnetism.jpg\">\r\n    </div>\r\n    <div class=\"title\">Scorpions - Animal Magnetism</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/redsnapper_princeblimey.jpg\">\r\n    </div>\r\n    <div class=\"title\">Red Snapper - Prince Blimey</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/pearljam_ten.jpg\">\r\n    </div>\r\n    <div class=\"title\">Pearl Jam - Ten</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/obliteration_nekropsalms.jpg\">\r\n    </div>\r\n    <div class=\"title\">Obliteration - Nekropsalms</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/nirvana_nevermind.jpg\">\r\n    </div>\r\n    <div class=\"title\">Nirvana - Nevermind</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/judaspriest_painkiller.jpg\">\r\n    </div>\r\n    <div class=\"title\">Judas Priest - Painkiller</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/deftones_whitepony.jpg\">\r\n    </div>\r\n    <div class=\"title\">Deftones - White Pony</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/deftones_gore.jpg\">\r\n    </div>\r\n    <div class=\"title\">Deftones - Gore</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/deftones_aroundthefur.jpg\">\r\n    </div>\r\n    <div class=\"title\">Deftones - Around the Fur</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/deftones_adrenaline.jpg\">\r\n    </div>\r\n    <div class=\"title\">Deftones - Adrenaline</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/death_human.jpg\">\r\n    </div>\r\n    <div class=\"title\">Death - Human</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/blacksabbath_paranoid.jpg\">\r\n    </div>\r\n    <div class=\"title\">Black Sabbath - Paranoid</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/aliceinchains_mtvunplugged.jpg\">\r\n    </div>\r\n    <div class=\"title\">Alice in Chains - MTV Unplugged</div>\r\n\r\n    <div class=\"vinyl\">\r\n      <img src=\"https://static.kazimariusz.com/asset/albumcover/aliceinchains_dirt.jpg\">\r\n    </div>\r\n    <div class=\"title\">Alice in Chains - Dirt</div>\r\n\r\n  </div>', '2026-11-25 16:17:11'),
(2, 6, 'Ptm pumas', 'lo uniko k me consuela es k van a korrer a duarte :\'v', '2026-11-25 18:47:30'),
(3, 7, 'Just my opinion', 'Que se retira cristiano ronaldo? A mi avisame cuando se retire el machismo en mexico', '2026-11-26 06:38:20'),
(4, 7, 'ODIO LOS COLICOS', 'POR QUE A ELLAS CARAJO', '2026-11-26 13:16:23'),
(5, 9, 'Proyecto playboicarti en proceso', 'se vienen cositas cabrones', '2026-11-26 14:48:11');

-- --------------------------------------------------------

--
-- Table structure for table `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nombre_usuario` varchar(50) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `fecha_creacion` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre_usuario`, `correo`, `contrasena`, `fecha_creacion`) VALUES
(1, 'Elias', 'elias@gmail.com', '$2y$10$FpNUKlpdfaIbtPUGe6eKVecqr6BKKcb.QBnMcxLiYr5CnQqy6ES3K', '2026-11-25 16:13:38'),
(3, 'pilincin', 'pilincin@gmail.com', '$2y$10$ltMvEWUKT1M.T/mm3PFrfeRcBZwIfB4GYZieDoTNSt0TeLkuLogrm', '2026-11-25 16:22:51'),
(4, 'uwuaña', 'uwu@gmail.com', '$2y$10$z/YYvxGTN.9VczkUB1eW2.VbH.nX0ffQ66f/1q38y5zYN8JgGkXVa', '2026-11-25 16:23:47'),
(6, 'matilin', 'matilin@gmail.com', '$2y$10$RJCbgtq85r4PwgcTle4j0.uhzNgRZeLbFR9basB8Hyu59MoyjW7eW', '2026-11-25 18:00:30'),
(7, 'andres', 'andres@gmail.com', '$2y$10$BTwgtB7Zkd8alDXCeAOH2e8vfuO4mmEmxvtLdrbaRJ9TywhAvTbhW', '2026-11-26 04:34:58'),
(8, 'Dylan', 'dylan@gmail.com', '$2y$10$3F.tn2zhm3wv9Cb73OoGKuW/t8YDeKIsq9x6wGUUPBlFJlOgoGHEq', '2026-11-26 06:55:53'),
(9, 'miguelonch', 'miguel@gmail.com', '$2y$10$hFyFOFAVbbfkweJcrkE.jun62pjdwezMJn893wBz7xJlOpQAA6V8a', '2026-11-26 13:27:03');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `amistades`
--
ALTER TABLE `amistades`
  ADD PRIMARY KEY (`id_amistad`),
  ADD KEY `id_usuario_solicitud` (`id_usuario_solicitud`),
  ADD KEY `idx_amistades_solicitud` (`id_usuario_solicitud`),
  ADD KEY `idx_amistades_aceptado` (`id_usuario_aceptado`);

--
-- Indexes for table `comentarios`
--
ALTER TABLE `comentarios`
  ADD PRIMARY KEY (`id_comentario`),
  ADD KEY `idx_comentarios_publicacion` (`id_publicacion`),
  ADD KEY `idx_comentarios_usuario` (`id_usuario`);

--
-- Indexes for table `perfiles`
--
ALTER TABLE `perfiles`
  ADD PRIMARY KEY (`id_perfil`),
  ADD UNIQUE KEY `id_usuario` (`id_usuario`),
  ADD KEY `idx_perfiles_usuario` (`id_usuario`);

--
-- Indexes for table `publicaciones`
--
ALTER TABLE `publicaciones`
  ADD PRIMARY KEY (`id_publicacion`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `idx_publicaciones_usuario` (`id_usuario`);

--
-- Indexes for table `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `nombre_usuario` (`nombre_usuario`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `amistades`
--
ALTER TABLE `amistades`
  MODIFY `id_amistad` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `comentarios`
--
ALTER TABLE `comentarios`
  MODIFY `id_comentario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `perfiles`
--
ALTER TABLE `perfiles`
  MODIFY `id_perfil` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=97;

--
-- AUTO_INCREMENT for table `publicaciones`
--
ALTER TABLE `publicaciones`
  MODIFY `id_publicacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `amistades`
--
ALTER TABLE `amistades`
  ADD CONSTRAINT `fk_amistades_aceptado` FOREIGN KEY (`id_usuario_aceptado`) REFERENCES `usuarios` (`id_usuario`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_amistades_solicitud` FOREIGN KEY (`id_usuario_solicitud`) REFERENCES `usuarios` (`id_usuario`) ON UPDATE CASCADE;

--
-- Constraints for table `comentarios`
--
ALTER TABLE `comentarios`
  ADD CONSTRAINT `fk_comentarios_publicacion` FOREIGN KEY (`id_publicacion`) REFERENCES `publicaciones` (`id_publicacion`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_comentarios_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `perfiles`
--
ALTER TABLE `perfiles`
  ADD CONSTRAINT `fk_perfiles_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `publicaciones`
--
ALTER TABLE `publicaciones`
  ADD CONSTRAINT `fk_publicaciones_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `perfiles` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
