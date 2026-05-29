import Foundation

/// Bundle for the mundo_virtual project
public let mundo_virtualBundle = Bundle.module

public let escenario_planeta = "planetario/escena"

public let planetas = [
    "luna_1",
]

enum Notificationes{
    case da_un_salto
}

let Notificacion: [Notificationes: String] = [
    Notificationes.da_un_salto: "da_un_salto"
]
