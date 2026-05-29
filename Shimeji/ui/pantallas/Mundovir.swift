//
//  Mundovir.swift
//  Shimeji
//
//  Created by alumno on 5/25/26.
//

import SwiftUI

// Estructuras de datos
struct Personaje: Identifiable {
    let id = UUID()
    let nombre: String
    let color: Color
    let icono: String
}

struct Pista: Identifiable {
    let id = UUID()
    let texto: String
    let tipo: TipoPista
}

enum TipoPista: String {
    case visual = "Visual (Cubo AR)"
    case ia = "IA (Gato Francés)"
    case misterio = "Secreto"
}

// Estos son los personajes que aparecerán en tu menú
let misPersonajes = [
    Personaje(nombre: "Astronito", color: .cyan, icono: "👨‍🚀"),
    Personaje(nombre: "Gato Galáctico", color: .orange, icono: "🐈"),
    Personaje(nombre: "Shimeji Rey", color: .purple, icono: "👑")
]
