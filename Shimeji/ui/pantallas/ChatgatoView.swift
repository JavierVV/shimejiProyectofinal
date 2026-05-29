//
//
//  Shimeji
//
//  Created by alumno on 5/25/26.
//

import SwiftUI
import FirebaseFirestore

struct ChatGatoView: View {

    @Environment(GameManager.self) var game

    @State private var textoUsuario = ""
    @State private var mensajeGato = "Miau... Bonjour! Soy el Gato Francés. ¿Buscas una pista?"

    let db = Firestore.firestore()

    var body: some View {

        VStack(spacing: 20) {

            Text("🐈 Gato Francés")
                .font(.largeTitle)
                .bold()
                .foregroundStyle(.white)

            Text(mensajeGato)
                .padding()
                .background(.white)
                .cornerRadius(15)
                .foregroundStyle(.black)
                .padding()

            Spacer()

            HStack {

                TextField("Escribe aquí...", text: $textoUsuario)
                    .textFieldStyle(.roundedBorder)

                Button("Enviar") {

                    guard !textoUsuario.isEmpty else { return }

                    let mensaje = textoUsuario

                    // -----------------------------
                    // GUARDAR EN FIREBASE
                    // -----------------------------
                    db.collection("chat").addDocument(data: [
                        "mensaje": mensaje,
                        "usuario": "Jugador",
                        "fecha": Timestamp()
                    ])

                    // -----------------------------
                    // RESPUESTA SIMPLE DEL GATO
                    // -----------------------------
                    mensajeGato = "¡Miau! Buena elección. He guardado una pista en tu glosario."

                    // -----------------------------
                    // TU LÓGICA ORIGINAL
                    // -----------------------------
                    game.descubrirPista(
                        texto: "El gato dice: '\(mensaje)' es la clave",
                        tipo: .ia
                    )

                    textoUsuario = ""
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()

            Button("Volver al Menú") {
                game.pantallaActual = .menu
            }
            .foregroundStyle(.orange)
            .padding(.bottom)
        }
        .background(Color.black.opacity(0.8).ignoresSafeArea())
    }
}

#Preview {
    ChatGatoView()
        .environment(GameManager())
}
