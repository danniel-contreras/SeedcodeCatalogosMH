//
//  CatalogItem.swift
//  SeedcodeCatalogosMH
//
//  Un ítem de cualquier catálogo del Ministerio de Hacienda.
//  Todos los catálogos comparten esta forma: id, código, texto y estado.
//  Los municipios agregan el código del departamento y los distritos
//  agregan el departamento y el municipio.
//

import Foundation

public struct CatalogItem: Decodable, Sendable, Identifiable, Hashable {
    public let id: Int
    public let codigo: String
    public let valores: String
    public let isActivated: Int?

    /// Código del departamento al que pertenece (municipios y distritos).
    public let departamento: String?

    /// Código del municipio al que pertenece (solo distritos).
    public let municipio: String?

    public init(
        id: Int,
        codigo: String,
        valores: String,
        isActivated: Int? = nil,
        departamento: String? = nil,
        municipio: String? = nil
    ) {
        self.id = id
        self.codigo = codigo
        self.valores = valores
        self.isActivated = isActivated
        self.departamento = departamento
        self.municipio = municipio
    }

    /// Texto listo para mostrar en la app.
    public var displayName: String {
        valores.capitalized
    }

    /// Vigente en el catálogo.
    public var isActive: Bool {
        isActivated == 1
    }
}
