//
//  ObraDeArte.swift
//  obraDeArte
//
//  Created by Alberto Ortiz zavaleta on 18/01/26.
//

import Foundation

struct ObraDeArte: Identifiable {

    var id = UUID()

    var titulo: String

    var artista: String

    var year: String

    var tecnica: String

    var imagen: String
    
    static var listaObras: [ObraDeArte] = [

              ObraDeArte(titulo: "Cerro de la silla", artista: "Karla Rojas", year: "2015", tecnica: "Fotografía", imagen: "paisajeCerroSilla"),

              ObraDeArte(titulo: "Paisaje Con Luces", artista: "Federico Buenavista", year: "2000", tecnica: "Oleo", imagen: "paisajeConLuces"),

              ObraDeArte(titulo: "Cascada ", artista: "Guadalupe Leal", year: "1978", tecnica: "Oleo.", imagen: "cascada"),

              ObraDeArte(titulo: "Atardecer", artista: "Karla Rojas", year: "2011", tecnica: "Oleo", imagen: "atardecer"),

              ObraDeArte(titulo: "Desde las nubes", artista: "Federico Buenavista", year: "2021", tecnica: "Oleo", imagen: "desdeLasNubes"),

              ObraDeArte(titulo: "Montañas", artista: "Patricia Robles", year: "2001", tecnica: "Acuarela", imagen: "montañas"),

              ObraDeArte(titulo: "Paisaje Campirano", artista: "Patricia Robles", year: "1992", tecnica: "Lápiz.", imagen: "paisajeCampirano")

       ]
 }
