# SeedcodeCatalogosMH

Catálogos del Ministerio de Hacienda de El Salvador para Swift.

Es una réplica del paquete de npm
[seedcode-catalogos-mh](https://www.npmjs.com/package/seedcode-catalogos-mh)
9.0.1: mismos datos y mismos métodos.

## Requisitos

- iOS 17 o superior, o macOS 14 o superior.
- Swift 5.9 o superior.

## Instalación

En Xcode: File → Add Package Dependencies → pega la URL del repositorio.

O en `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/TU_USUARIO/SeedcodeCatalogosMH.git", from: "9.0.1")
]
```

## Uso

```swift
import SeedcodeCatalogosMH

let catalogos = SeedcodeCatalogosMHService.shared

let tiposDocumento = catalogos.get022TipoDeDocumentoDeIde()
let departamentos = catalogos.get012Departamento()
let municipios = catalogos.get013Municipio(departamento: "03")
let distritos = catalogos.get008Distrito(departamento: "03", municipio: "14")

let actividades = catalogos.get019CodigoDeActividaEcono(
    name: "restaurante",
    page: 1,
    pageSize: 25
)
```

Cada ítem es un `CatalogItem` con `codigo`, `valores`, `id` e `isActivated`.
Los municipios agregan `departamento` y los distritos agregan `departamento`
y `municipio`.

`get019CodigoDeActividaEcono` devuelve 25 ítems por página. Usa
`pageSize: 1000` para traer todas las actividades.

`normalize(_:)` quita acentos y signos para buscar, igual que en Node.

> Nota: la app SWIFT_PRIMERA_APP usa el formato `project.xcproj` y compila
> las fuentes del paquete dentro del target. En un proyecto Xcode normal,
> agrega el paquete y usa `import SeedcodeCatalogosMH`.

## Datos

33 catálogos exportados de `seedcode-catalogos-mh` 9.0.1. Los textos están en
mayúsculas, como en el paquete original.

## Atribución

Los datos vienen de
[seedcode-catalogos-mh](https://www.npmjs.com/package/seedcode-catalogos-mh),
Copyright (c) 2024 SeedCode SV, con licencia MIT.

El código Swift es una adaptación de ese paquete.

## Licencia

MIT. Ver [LICENSE](LICENSE).
