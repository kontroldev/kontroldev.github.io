import Foundation
import Ignite

/// Idiomas de la web. El español vive en la raíz y el inglés (EE. UU.) bajo `/en/`.
///
/// Ignite solo admite un idioma por sitio, así que el idioma de cada página
/// se deduce de su ruta.
enum SiteLanguage: CaseIterable, Sendable {
    case spanish
    case english

    /// Carpeta de `Content` y prefijo de URL de las notas en inglés.
    static let englishArticleType = "en"

    /// Detecta el idioma a partir de la ruta de una página, p. ej. `/en/blog/`.
    init(path: String) {
        self = path == "/en" || path.hasPrefix("/en/") ? .english : .spanish
    }

    /// Detecta el idioma de una nota a partir de su carpeta en `Content`.
    init(article: Article) {
        self = article.type == Self.englishArticleType ? .english : .spanish
    }

    /// Prefijo de las rutas en este idioma: `""` para español y `"/en"` para inglés.
    var pathPrefix: String {
        switch self {
        case .spanish: ""
        case .english: "/en"
        }
    }

    /// Tipo de las notas de este idioma, que Ignite toma de la carpeta de `Content`.
    var articleType: String {
        switch self {
        case .spanish: "blog"
        case .english: Self.englishArticleType
        }
    }

    /// Código para atributos `lang` y `hreflang`.
    var code: String {
        switch self {
        case .spanish: "es-ES"
        case .english: "en-US"
        }
    }

    var other: SiteLanguage {
        self == .spanish ? .english : .spanish
    }

    /// Añade el prefijo del idioma a una ruta de la web, p. ej. `/blog/` → `/en/blog/`.
    func path(_ path: String) -> String {
        pathPrefix + path
    }

    var strings: SiteStrings {
        switch self {
        case .spanish: .spanish
        case .english: .english
        }
    }
}

/// Textos de la interfaz que se repiten en varias páginas.
struct SiteStrings: Sendable {
    let titleSuffix: String
    let skipToContent: String
    let mainNavigation: String
    let homeLabel: String
    let navExperience: String
    let navEducation: String
    let navProjects: String
    let toggleTheme: String
    let switchLanguage: String
    let switchLanguageLabel: String
    let footerTech: String
    let blogKicker: String
    let blogDescription: String
    let allNotes: String
    let backToAllNotes: String
    let allFilter: String
    let allTags: String
    let tagsTitle: String
    let defaultTag: String
    let viewRepository: String
    let numericDateFormat: String
    let longDateFormat: String
    let locale: Locale

    static let spanish = SiteStrings(
        titleSuffix: " — Desarrollo iOS",
        skipToContent: "Saltar al contenido",
        mainNavigation: "Navegación principal",
        homeLabel: "Raúl Gallego, inicio",
        navExperience: "Desarrollo",
        navEducation: "Formación",
        navProjects: "Proyectos",
        toggleTheme: "Cambiar tema",
        switchLanguage: "EN",
        switchLanguageLabel: "Read in English",
        footerTech: #"Web desarrollada en Swift con <a href="https://github.com/twostraws/Ignite">Ignite</a>, proyecto creado por <a href="https://github.com/twostraws">Paul Hudson</a>."#,
        blogKicker: "Cuaderno de desarrollo",
        blogDescription: "Swift, Viñe y el trabajo detrás de cada decisión.",
        allNotes: "← Todas las notas",
        backToAllNotes: "Volver a todas las notas",
        allFilter: "Todos",
        allTags: "Todas",
        tagsTitle: "Etiquetas",
        defaultTag: "Nota",
        viewRepository: "Ver repositorio ↗",
        numericDateFormat: "dd/MM/yy",
        longDateFormat: "d MMM yyyy",
        locale: Locale(identifier: "es_ES")
    )

    static let english = SiteStrings(
        titleSuffix: " — iOS Development",
        skipToContent: "Skip to content",
        mainNavigation: "Main navigation",
        homeLabel: "Raúl Gallego, home",
        navExperience: "Experience",
        navEducation: "Education",
        navProjects: "Projects",
        toggleTheme: "Toggle theme",
        switchLanguage: "ES",
        switchLanguageLabel: "Leer en español",
        footerTech: #"Built in Swift with <a href="https://github.com/twostraws/Ignite">Ignite</a>, a project created by <a href="https://github.com/twostraws">Paul Hudson</a>."#,
        blogKicker: "Development notebook",
        blogDescription: "Swift, Viñe, and the work behind every decision.",
        allNotes: "← All notes",
        backToAllNotes: "Back to all notes",
        allFilter: "All",
        allTags: "All",
        tagsTitle: "Tags",
        defaultTag: "Note",
        viewRepository: "View repository ↗",
        numericDateFormat: "MM/dd/yy",
        longDateFormat: "MMM d, yyyy",
        locale: Locale(identifier: "en_US")
    )
}

/// Etiquetas de las notas.
///
/// Las notas de los dos idiomas usan en `tags:` el nombre en español, que sirve de
/// identificador común. Así una etiqueta tiene una página en cada idioma y Ignite
/// no genera en `/tags/` páginas vacías para los nombres en inglés.
enum TagNames {
    /// Nombre en inglés de cada etiqueta. Si una nota usa una etiqueta nueva, añádela aquí.
    static let english: [String: String] = [
        "Apple": "Apple",
        "Apple Silicon": "Apple Silicon",
        "Desarrollo": "Development",
        "Git": "Git",
        "Inteligencia artificial": "Artificial Intelligence",
        "iOS 27": "iOS 27",
        "Privacidad": "Privacy",
        "Producto": "Product",
        "Refactorización": "Refactoring",
        "Swift": "Swift",
        "SwiftUI": "SwiftUI",
        "Viñe": "Viñe",
        "Vozenta": "Vozenta",
        "Xcode": "Xcode"
    ]

    /// Nombre visible de una etiqueta en el idioma indicado.
    static func displayName(_ tag: String, in language: SiteLanguage) -> String {
        switch language {
        case .spanish: tag
        case .english: english[tag] ?? tag
        }
    }

    /// Ruta de la página de una etiqueta, con el mismo formato que usa Ignite.
    static func path(for tag: String, in language: SiteLanguage) -> String {
        language.path("/tags/\(displayName(tag, in: language).convertedToSlug())/")
    }
}

/// Ruta equivalente de una página en el otro idioma.
///
/// Las notas traducidas comparten nombre de archivo, así que `/blog/x` equivale a
/// `/en/blog/x`. Las páginas de etiquetas cambian de nombre al traducirse.
func counterpartPath(of path: String) -> String {
    let language = SiteLanguage(path: path)
    let target = language.other
    var localPath = String(path.dropFirst(language.pathPrefix.count))
    if localPath.isEmpty { localPath = "/" }

    let tagPrefix = "/tags/"
    if localPath.hasPrefix(tagPrefix), localPath != tagPrefix {
        let slug = localPath.dropFirst(tagPrefix.count).trimmingCharacters(in: CharacterSet(charactersIn: "/"))
        if let tag = TagNames.english.keys.sorted().first(where: {
            TagNames.displayName($0, in: language).convertedToSlug() == slug
        }) {
            return TagNames.path(for: tag, in: target)
        }
        return target.path(tagPrefix)
    }

    return target.path(localPath)
}

func formatDate(_ date: Date, in language: SiteLanguage = .spanish) -> String {
    format(date, pattern: language.strings.longDateFormat, locale: language.strings.locale)
}

func formatNumericDate(_ date: Date, in language: SiteLanguage = .spanish) -> String {
    format(date, pattern: language.strings.numericDateFormat, locale: language.strings.locale)
}

private func format(_ date: Date, pattern: String, locale: Locale) -> String {
    let formatter = DateFormatter()
    formatter.locale = locale
    formatter.dateFormat = pattern
    return formatter.string(from: date)
}
