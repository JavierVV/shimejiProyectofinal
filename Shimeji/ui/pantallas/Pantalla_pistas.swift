//
//  pantalla_pruebas.swift
//  Shimeji
//
//  Created by alumno on 5/6/26.
//

import SwiftUI

struct PantallaPistas: View {
    @Environment(GameManager.self) var game // Accedemos a las pistas guardadas

    var body: some View {
        VStack {
            Text("📜 Glosario de Pistas")
                .font(.largeTitle).bold()
                .foregroundStyle(.white)
                .padding()

            if game.pistasDescubiertas.isEmpty {
                Spacer()
                Text("Aún no has encontrado pistas.\n¡Explora el AR o habla con el gato!")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.gray)
                Spacer()
            } else {
                List(game.pistasDescubiertas) { pista in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(pista.texto)
                                .font(.headline)
                            Text(pista.tipo.rawValue)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        Image(systemName: "checkmark.seal.fill")
                            .foregroundStyle(.green)
                    }
                    .listRowBackground(Color.white.opacity(0.1))
                }
                .scrollContentBackground(.hidden)
            }

            Button(action: {
                game.pantallaActual = .menu
            }) {
                Text("Regresar al Menú")
                    .bold()
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.purple)
                    .foregroundStyle(.white)
                    .cornerRadius(15)
            }
            .padding()
        }
        .background(Color.black)
    }
}
 
#Preview {
    PantallaPistas( )
        .environment(ControladorAplicacion())
        .environment(GameManager())
}

