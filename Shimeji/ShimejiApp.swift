//
//  ShimejiApp.swift
//  Shimeji
//
//  Created by alumno on 4/20/26.
//

/*import SwiftUI
import FirebaseCore


@main
struct ShimejiApp: App {
    @State var controlador_general = ControladorAplicacion()
    
    init(){
        FirebaseApp.configure()
    }
    var body: some Scene {
        WindowGroup {
            Inicio()
                .environment(controlador_general)
        }
    }
}
*/

import SwiftUI
import FirebaseCore

@main
struct ShimejiApp: App {
    // Mantienes tu controlador técnico
    @State var controlador_general = ControladorAplicacion()
    // Agregas el nuevo gestor de juego
    @State var gameManager = GameManager()
    
    init(){
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            Inicio()
                .environment(controlador_general)
                .environment(gameManager)
        }
    }
}
