//
//  Untitled.swift
//  Shimeji
//
//  Created by alumno on 5/25/26.
//

import SwiftUI
import RealityKit

struct SeguimientoImagenes: View {

    @Environment(ControladorAplicacion.self) var controlador
    @Environment(GameManager.self) var game

    var body: some View {

        RealityView { content in

            // 🔵 CREAMOS UN ANCLA EN EL MUNDO
            let anchor = AnchorEntity(world: SIMD3<Float>(0, 0, -1))

            // 🌕 AQUÍ TU OBJETO (puedes cambiar box por luna después)
            let objeto = ModelEntity(
                mesh: .generateSphere(radius: 0.2),
                materials: [SimpleMaterial(color: .white, isMetallic: true)]
            )

            // ✨ habilitar interacción
            objeto.generateCollisionShapes(recursive: true)
            objeto.components.set(InputTargetComponent())

            // 🔗 unir objeto al anchor
            anchor.addChild(objeto)

            // 📌 agregar al AR
            content.add(anchor)
        }
        .gesture(
            SpatialTapGesture()
                .targetedToAnyEntity()
                .onEnded { _ in

                    game.descubrirPista(
                        texto: "¡Has encontrado la Luna en el espacio!",
                        tipo: .visual
                    )

                    print("🌕 Pista guardada en el glosario")
                }
        )
    }
}
