//
//  GameManager.swift
//  Shimeji
//
//  Created by alumno on 5/25/26.
//


import SwiftUI
import Observation

// 1. Definimos los nombres de las pantallas
enum PantallasJuego: Equatable {
    case cargando
    case menu
    case ar
    case chat
    case pistas
}

@Observable
class GameManager {
    // 2. Estado inicial
    var pantallaActual: PantallasJuego = .cargando
    
    // 3. Almacén de pistas (Para la Pantalla 5)
    var pistasDescubiertas: [Pista] = []
    
    // 4. Los 3 Personajes (Para la Pantalla 2)
    let personajes = [
        Personaje(nombre: "Astronito", color: .cyan, icono: "👨‍🚀"),
        Personaje(nombre: "Gato Galáctico", color: .orange, icono: "🐈"),
        Personaje(nombre: "Shimeji Rey", color: .purple, icono: "👑")
    ]
    
    init() {
        // Transición automática de Carga a Menú tras 2 segundos
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            withAnimation {
                self.pantallaActual = .menu
            }
        }
    }
    
    // Función para añadir pistas desde cualquier pantalla
    func descubrirPista(texto: String, tipo: TipoPista) {
        let nueva = Pista(texto: texto, tipo: tipo)
        pistasDescubiertas.append(nueva)
    }
}
