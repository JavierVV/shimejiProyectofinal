//
//  ContentView.swift
//  Shimeji
//
//  Created by alumno on 4/20/26.
//

import SwiftUI
import RealityKit

struct Inicio: View {
    @Environment(ControladorAplicacion.self) var controlador
    @Environment(GameManager.self) var game
    
    @State private var lejitud: Float = 0
    
    var body: some View {
        ZStack {
            
            // Fondo Espacial
            LinearGradient(
                colors: [Color.indigo, Color.black],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack {
                
                switch game.pantallaActual {
                    
                case .cargando:
                    VStack(spacing: 20) {
                        ProgressView()
                            .tint(.pink)
                            .scaleEffect(2)
                        
                        Text("Cargando Mundo Virtual...")
                            .foregroundStyle(.white)
                    }
                    
                case .menu:
                    VStack(spacing: 20) {
                        
                        // LOGO
                        Image("logoimg")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 350, height: 220)
                            .padding(.top, 20)
                        
                        // Fila de personajes
                        HCenterRow {
                            ForEach(game.personajes) { personaje in
                                VStack {
                                    
                                    Text(personaje.icono)
                                        .font(.largeTitle)
                                    
                                    Text(personaje.nombre)
                                        .font(.caption)
                                        .bold()
                                        .foregroundStyle(.white)
                                }
                                .padding()
                                .background(.white.opacity(0.1))
                                .cornerRadius(15)
                            }
                        }
                        
                        // Botón iniciar
                        BotonMenu(
                            titulo: "🚀 Iniciar AR",
                            color: .green
                        ) {
                            game.pantallaActual = .ar
                        }
                        
                        // Botón pistas
                        BotonMenu(
                            titulo: "📜 Ver Pistas",
                            color: .purple
                        ) {
                            game.pantallaActual = .pistas
                        }
                    }
                    
                case .ar:
                    VStack {
                        
                        // Vista AR
                        SeguimientoImagenes()
                            .frame(maxWidth: .infinity)
                            .frame(height: 400)
                            .cornerRadius(20)
                            .padding()
                        
                        // Slider distancia
                        VStack {
                            Text("Distancia: \(Int(lejitud))m")
                                .foregroundStyle(.white)
                            
                            Slider(value: $lejitud, in: 0...5)
                                .onChange(of: lejitud) { _, v in
                                    controlador.alejar_planetas(lejitud: v)
                                }
                        }
                        .padding()
                        
                        // Botones inferiores
                        HStack {
                            
                            BotonMenu(
                                titulo: "💬 Chat",
                                color: .blue
                            ) {
                                game.pantallaActual = .chat
                            }
                            
                            BotonMenu(
                                titulo: "🏠 Menú",
                                color: .gray
                            ) {
                                game.pantallaActual = .menu
                            }
                        }
                    }

                case .chat:
                    ChatGatoView()

                case .pistas:
                    PantallaPistas()
                }
            }
        }
    }
}

// --------------------------------------------------
// COMPONENTES AUXILIARES
// --------------------------------------------------

struct BotonMenu: View {
    
    let titulo: String
    let color: Color
    let accion: () -> Void
    
    var body: some View {
        Button(action: accion) {
            
            Text(titulo)
                .bold()
                .foregroundStyle(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .background(color)
                .cornerRadius(12)
                .shadow(radius: 5)
        }
        .padding(.horizontal)
    }
}

struct HCenterRow<Content: View>: View {
    
    let content: () -> Content
    
    var body: some View {
        HStack(spacing: 15) {
            content()
        }
    }
}

// --------------------------------------------------
// PREVIEW
// --------------------------------------------------

#Preview {
    Inicio()
        .environment(ControladorAplicacion())
        .environment(GameManager())
}
