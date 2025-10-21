import 'package:flutter/material.dart';

enum ShortName {
  COMPUTADORA,
  PANTALLA,
  IMPRESORA,
  ESCANER,
  SILLA,
  MESA,
  ESCRITORIO,
  TELEFONO,
  ELECTRODOMESTICO,
  MAQUINADEESCRIBIR,
  AUTOMOVIL,
  LIBRERO,
  ARCHIVERO,
  SILLONES,
  OTROS,
  SOFTWARE;

  static ShortName fromString(String value) {
    const map = {
      'Computadora': ShortName.COMPUTADORA,
      'Pantalla': ShortName.PANTALLA,
      'Impresora': ShortName.IMPRESORA,
      'Escaner': ShortName.ESCANER,
      'Silla': ShortName.SILLA,
      'Mesa': ShortName.MESA,
      'Escritorio': ShortName.ESCRITORIO,
      'Teléfono': ShortName.TELEFONO,
      'Electrodomestico': ShortName.ELECTRODOMESTICO,
      'Maquina de escribir': ShortName.MAQUINADEESCRIBIR,
      'Automovil': ShortName.AUTOMOVIL,
      'Librero': ShortName.LIBRERO,
      'Archivero': ShortName.ARCHIVERO,
      'Sillones': ShortName.SILLONES,
      'Otros': ShortName.OTROS,
      'Software': ShortName.SOFTWARE,
    };
    return map[value] ?? ShortName.OTROS;
  }

  AssetImage get icon {
    const map = {
      COMPUTADORA: AssetImage("assets/icons/computadora.png"),
      PANTALLA: AssetImage("assets/icons/pantalla.png"),
      IMPRESORA: AssetImage("assets/icons/impresora.png"),
      ESCANER: AssetImage("assets/icons/escaner.png"),
      SILLA: AssetImage("assets/icons/silla.png"),
      MESA: AssetImage("assets/icons/mesa.png"),
      ESCRITORIO: AssetImage("assets/icons/escritorio.png"),
      TELEFONO: AssetImage("assets/icons/telefono.png"),
      ELECTRODOMESTICO: AssetImage("assets/icons/electro.png"),
      MAQUINADEESCRIBIR: AssetImage("assets/icons/escribir.png"),
      AUTOMOVIL: AssetImage("assets/icons/automovil.png"),
      LIBRERO: AssetImage("assets/icons/librero.png"),
      ARCHIVERO: AssetImage("assets/icons/archivero.png"),
      SILLONES: AssetImage("assets/icons/sillones.png"),
      OTROS: AssetImage("assets/icons/otros.png"),
      SOFTWARE: AssetImage("assets/icons/software.png"),
    };
    return map[this] ?? const AssetImage("assets/icons/otros.png");
  }

  String get name {
    const map = {
      COMPUTADORA: 'Computadora',
      PANTALLA: 'Pantalla',
      IMPRESORA: 'Impresora',
      ESCANER: 'Escaner',
      SILLA: 'Silla',
      MESA: 'Mesa',
      ESCRITORIO: 'Escritorio',
      TELEFONO: 'Teléfono',
      ELECTRODOMESTICO: 'Electrodomestico',
      MAQUINADEESCRIBIR: 'Maquina de escribir',
      AUTOMOVIL: 'Automovil',
      LIBRERO: 'Librero',
      ARCHIVERO: 'Archivero',
      SILLONES: 'Sillones',
      OTROS: 'Otros',
      SOFTWARE: 'Software',
    };
    return map[this] ?? 'Otros';
  }
}
