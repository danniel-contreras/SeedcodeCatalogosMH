//
//  SeedcodeCatalogosMHService.swift
//  SeedcodeCatalogosMH
//
//  Réplica en Swift del paquete de npm `seedcode-catalogos-mh` 9.0.1 (MIT).
//  Mismos datos y mismos métodos que la versión de Node:
//  - 33 catálogos exportados a Resources/catalogos.json.
//  - Todos los textos en mayúsculas, como normalizeCatalogUppercase.
//  - get019 filtra con normalize y pagina con pageSize 25 por defecto.
//  - get013 y get008Distrito filtran por los códigos recibidos.
//
//  Uso:
//      let tipos = SeedcodeCatalogosMHService.shared.get022TipoDeDocumentoDeIde()
//

import Foundation

public final class SeedcodeCatalogosMHService: Sendable {
    public static let shared = SeedcodeCatalogosMHService()

    /// Todos los catálogos, ya normalizados.
    private let catalogs: [String: [CatalogItem]]

    public init() {
        catalogs = Self.loadCatalogs()
    }

    // MARK: - Catálogos 001 a 011

    public func get001AmbienteDeDestino() -> [CatalogItem] {
        get("cat001_ambiente_de_destino")
    }

    public func get002TipoDeDocumento() -> [CatalogItem] {
        get("cat002_tipo_de_documento")
    }

    public func get003ModeloDeFacturacion() -> [CatalogItem] {
        get("cat003_modelo_de_facturacion")
    }

    public func get004TipoDeTransmision() -> [CatalogItem] {
        get("cat004_tipo_de_transmision")
    }

    public func get005TipoDeContingencum() -> [CatalogItem] {
        get("cat005_tipo_de_contingencia")
    }

    public func get006RetencionIvaMh() -> [CatalogItem] {
        get("cat006_retencion_iva_mh")
    }

    public func get007TipoDeGeneracionDelD() -> [CatalogItem] {
        get("cat007_tipo_de_generacion_del_d")
    }

    /// Catálogo 008: distritos.
    public func get008() -> [CatalogItem] {
        get("cat008_distrito")
    }

    /// Catálogo 008: distritos de un municipio.
    public func get008Distrito(departamento: String, municipio: String) -> [CatalogItem] {
        get008().filter {
            $0.departamento == departamento && $0.municipio == municipio
        }
    }

    public func get009TipoDeEstablecimiento() -> [CatalogItem] {
        get("cat009_tipo_de_establecimiento")
    }

    public func get010CodigoDeServicioMedic() -> [CatalogItem] {
        get("cat010_codigo_de_servicio_medic")
    }

    public func get011TipoDeItem() -> [CatalogItem] {
        get("cat011_tipo_de_item")
    }

    // MARK: - Catálogos 012 a 022

    /// Catálogo 012: departamentos.
    public func get012Departamento() -> [CatalogItem] {
        get("cat012_departamento")
    }

    /// Catálogo 013: municipios de un departamento.
    public func get013Municipio(departamento: String) -> [CatalogItem] {
        get("cat013_municipio").filter { $0.departamento == departamento }
    }

    public func get014UnidadDeMedida() -> [CatalogItem] {
        get("cat014_unidad_de_medida")
    }

    public func get015Tributo() -> [CatalogItem] {
        get("cat015_tributo")
    }

    public func get016CondicionDeLaOperacio() -> [CatalogItem] {
        get("cat016_condicion_de_la_operacio")
    }

    public func get017FormaDePago() -> [CatalogItem] {
        get("cat017_forma_de_pago")
    }

    public func get018Plazo() -> [CatalogItem] {
        get("cat018_plazo")
    }

    /// Catálogo 019: códigos de actividad económica.
    /// - Parameters:
    ///   - name: filtra por texto del nombre. Vacío devuelve todos.
    ///   - page: página que empieza en 1.
    ///   - pageSize: tamaño de página. Por defecto 25, igual que Node.
    public func get019CodigoDeActividaEcono(
        name: String = "",
        page: Int = 1,
        pageSize: Int = 25
    ) -> [CatalogItem] {
        var result = get("cat019_codigo_de_activida_econo")

        if !name.isEmpty {
            let search = normalize(name.trimmingCharacters(in: .whitespacesAndNewlines))
            result = result.filter {
                normalize($0.valores.trimmingCharacters(in: .whitespacesAndNewlines))
                    .contains(search)
            }
        }

        let start = (page - 1) * pageSize
        guard start >= 0, pageSize > 0, start < result.count else { return [] }

        return Array(result[start..<min(start + pageSize, result.count)])
    }

    public func get020Pais() -> [CatalogItem] {
        get("cat020_pais")
    }

    public func get021OtrosDocumentosAsociad() -> [CatalogItem] {
        get("cat021_otros_documentos_asociad")
    }

    /// Catálogo 022: tipos de documento de identificación.
    public func get022TipoDeDocumentoDeIde() -> [CatalogItem] {
        get("cat022_tipo_de_documento_de_ide")
    }

    // MARK: - Catálogos 023 a 033

    /// Catálogo 023: operaciones especiales.
    public func get023OperacionesEspeciales() -> [CatalogItem] {
        get("cat023_operaciones_especiales")
    }

    /// Nombre anterior de get023OperacionesEspeciales.
    public func get023TipoDeContingencum() -> [CatalogItem] {
        get023OperacionesEspeciales()
    }

    /// Catálogo 024: motivo del evento.
    public func get024MotivoDelEvento() -> [CatalogItem] {
        get("cat024_motivo_del_evento")
    }

    /// Nombre anterior de get024MotivoDelEvento.
    public func get024TipoDeInvalidacion() -> [CatalogItem] {
        get024MotivoDelEvento()
    }

    public func get025TituloAQueRemitenLo() -> [CatalogItem] {
        get("cat025_titulo_a_que_remiten_los")
    }

    public func get026TipoDeDonacion() -> [CatalogItem] {
        get("cat026_tipo_de_donacion")
    }

    /// Catálogo 027: recinto fiscal.
    public func get027RecintoFiscal() -> [CatalogItem] {
        get("cat027_recinto_fiscal")
    }

    /// Nombre anterior de get027RecintoFiscal.
    public func get027TipoDePersona() -> [CatalogItem] {
        get027RecintoFiscal()
    }

    public func get028Regimen() -> [CatalogItem] {
        get("cat028_regimen")
    }

    public func get029TipoDePersona() -> [CatalogItem] {
        get("cat029_tipo_de_persona")
    }

    public func get030Transporte() -> [CatalogItem] {
        get("cat030_transporte")
    }

    public func get031Incoterm() -> [CatalogItem] {
        get("cat031_incoterm")
    }

    public func get032DomicilioFiscal() -> [CatalogItem] {
        get("cat032_domicilio_fiscal")
    }

    public func get033TipoDeRegimen() -> [CatalogItem] {
        get("cat033_tipo_de_regimen")
    }

    // MARK: - Búsqueda

    /// Igual que normalize de Node: quita acentos y signos, deja solo
    /// letras, números, guion bajo y espacios, y pasa todo a minúsculas.
    public func normalize(_ text: String) -> String {
        let decomposed = text.folding(options: [.diacriticInsensitive], locale: nil)
        var scalars = String.UnicodeScalarView()

        for scalar in decomposed.unicodeScalars {
            let isLetterOrNumber =
                (scalar.value >= 48 && scalar.value <= 57)       // 0-9
                || (scalar.value >= 65 && scalar.value <= 90)    // A-Z
                || (scalar.value >= 97 && scalar.value <= 122)   // a-z
            let isUnderscore = scalar == "_"
            let isSpace = CharacterSet.whitespacesAndNewlines.contains(scalar)

            if isLetterOrNumber || isUnderscore || isSpace {
                scalars.append(scalar)
            }
        }

        return String(scalars).lowercased()
    }

    // MARK: - Carga

    private func get(_ key: String) -> [CatalogItem] {
        catalogs[key] ?? []
    }

    private static func loadCatalogs() -> [String: [CatalogItem]] {
        guard
            let url = resourceURL(),
            let data = try? Data(contentsOf: url),
            let raw = try? JSONDecoder().decode([String: [CatalogItem]].self, from: data)
        else {
            return [:]
        }

        // Igual que el paquete de Node: los textos van en mayúsculas.
        return raw.mapValues { items in
            items.map {
                CatalogItem(
                    id: $0.id,
                    codigo: $0.codigo,
                    valores: $0.valores.uppercased(),
                    isActivated: $0.isActivated,
                    departamento: $0.departamento,
                    municipio: $0.municipio
                )
            }
        }
    }

    /// Ubica el JSON dentro del paquete o dentro de la app.
    private static func resourceURL() -> URL? {
        let bundle: Bundle

        #if SWIFT_PACKAGE
        bundle = .module
        #else
        bundle = .main
        #endif

        return bundle.url(forResource: "catalogos", withExtension: "json")
            ?? bundle.urls(forResourcesWithExtension: "json", subdirectory: nil)?
                .first { $0.lastPathComponent == "catalogos.json" }
    }
}
