import Foundation
import Ignite

struct SiteLayout: Layout {
    var body: some Document {
        Head {
            MetaLink(href: "/css/main.css?v=20260925-9", rel: .stylesheet)
            MetaLink(href: "/favicon.svg", rel: .icon)
            MetaTag(name: "theme-color", content: "#f5f5f7")
            MetaTag(name: "color-scheme", content: "light dark")
            MetaTag(property: "og:type", content: "website")
            MetaTag(name: "twitter:card", content: "summary_large_image")
        }
        Body {
            Include("site-header.html")
            content
            Include("site-footer.html")
        }
    }
}

struct RaulGallegoSite: Site {
    var name = "Raúl Gallego"
    var titleSuffix = " — Desarrollo iOS"
    var description: String? = "Notas de Raúl Gallego sobre Swift, desarrollo para plataformas Apple y Viñe."
    var url = URL(string: "https://kontroldev.github.io")!
    var author = "Raúl Gallego"
    var language: Language = .spanishSpain
    var homePage = Home()
    var layout = SiteLayout()
    var useDefaultBootstrapURLs: BootstrapOptions = .none
    var builtInIconsEnabled: BootstrapOptions = .none
    var feedConfiguration = FeedConfiguration(
        mode: .descriptionOnly,
        contentCount: 20,
        contentTypes: ["blog"]
    )

    var staticPages: [any StaticPage] {
        BlogArchive()
    }

    var articlePages: [any ArticlePage] {
        NoteArticle()
    }

    var tagPage = NotesTagPage()
}

struct Home: StaticPage {
    var title = "Raúl Gallego"
    var description = "Junior iOS Developer en Barcelona. Swift 6, SwiftUI, SwiftData, Swift Testing y desarrollo de productos reales para plataformas Apple."
    var image = URL(string: "https://kontroldev.github.io/og.png")

    var body: some HTML {
        ProfileHome()
    }
}

struct ProfileHome: HTML {
    var body: some HTML {
        Section {
            Section {
                Text("KontrolDev · Barcelona").class("profile-kicker")
                Text("Desarrollador iOS").font(.title1).class("profile-title")
                Text("Desarrollo aplicaciones iOS nativas con Swift 6 y SwiftUI, cuidando la arquitectura, los datos, las pruebas y la experiencia de uso.")
                    .class("profile-intro")
                Text("Swift 6 · SwiftUI · SwiftData · Swift Testing")
                    .class("profile-summary")
            }
            .class("profile-hero")

            Section {
                Text("Desarrollo").font(.title2).class("section-title")

                ProfessionalCard(
                    organization: "MacServiceBcn · Especialistas en Apple",
                    role: "Técnico informático · Especialista en Apple",
                    meta: "May. 2025–actualidad · Barcelona · Presencial",
                    points: [
                        "Encargado de Recepción y Atención al Cliente, responsable de la gestión integral del área de atención al cliente en un entorno tecnológico especializado en hardware de Apple.",
                        "Combino este trabajo con el desarrollo de Viñe, haciendo evolucionar una base de código mantenible más allá de ejercicios y tutoriales."
                    ],
                    tags: ["Hardware de Apple", "Atención al cliente", "Swift", "SwiftUI"]
                )

                ProfessionalCard(
                    organization: "Comunidades de soporte de Apple",
                    role: "Colaborador",
                    meta: "Jul. 2016–actualidad · 10 años contribuyendo",
                    points: [
                        "Ayudo a resolver incidencias relacionadas con macOS e iOS y comparto respuestas validadas y recomendadas por la comunidad.",
                        "Esta trayectoria refuerza mi capacidad de análisis, comunicación y resolución de problemas dentro del ecosistema Apple."
                    ],
                    tags: ["Ecosistema Apple", "Soporte técnico", "Comunidad", "Resolución de problemas"]
                )

                ProfessionalCard(
                    organization: "Comunidad MoureDev",
                    role: "Moderador y colaborador",
                    meta: "Comunidad de desarrollo de software",
                    points: [
                        "Facilito conversaciones, comparto conocimiento y ayudo a mantener una experiencia positiva para la comunidad.",
                        "Participo en iniciativas colaborativas y conversaciones técnicas sobre Swift."
                    ],
                    tags: ["Comunidad", "Mentoría", "Swift", "Colaboración"]
                )
            }
            .class("profile-section")
            .id("experiencia")

            Section {
                Text("Formación").font(.title2).class("section-title")

                ProfessionalCard(
                    organization: "Apple Coding Academy",
                    role: "Formación avanzada en desarrollo Apple",
                    meta: "2024–2025",
                    points: [
                        "Swift 6, SwiftUI, patrones de desarrollo y arquitectura.",
                        "SwiftData, concurrencia con async/await, trabajo en red y Swift Testing."
                    ],
                    tags: ["Swift 6", "SwiftUI", "SwiftData", "Swift Testing"]
                )
            }
            .class("profile-section")
            .id("formacion")

            Section {
                Text("Proyectos").font(.title2).class("section-title")

                Section {
                    ProjectCard(
                        name: "Viñe",
                        status: "Disponible en la App Store",
                        description: "Aplicación iOS para organizar colecciones de cómics, seguir series y próximos lanzamientos, e importar y leer archivos CBZ y PDF.",
                        links: [
                            ProjectLink(title: "Web ↗", url: "https://kontroldesignstudio.com/vine"),
                            ProjectLink(title: "App Store ↗", url: "https://apps.apple.com/es/app/vi%C3%B1e/id6809613945")
                        ],
                        tags: ["Swift 6", "SwiftUI", "SwiftData", "StoreKit 2", "PDFKit"]
                    )

                    ProjectCard(
                        name: "Vozenta",
                        status: "En desarrollo",
                        description: "Aplicación para Mac que transcribe audio y vídeo en local con modelos de Whisper, sin cuentas ni servidores externos.",
                        links: [
                            ProjectLink(title: "Ver web ↗", url: "https://kontroldesignstudio.com/vozenta")
                        ],
                        tags: ["Swift", "SwiftUI", "macOS", "Whisper"]
                    )

                    ProjectCard(
                        name: "Dragon Ball",
                        status: "Proyecto colaborativo",
                        description: "Aplicación iOS con una wiki y buscador de personajes, favoritos persistentes, consumo de una API pública y minijuegos.",
                        url: "https://github.com/kontroldev/Proyecto-Dragon-ball-Swift",
                        tags: ["Swift 6", "SwiftUI", "API REST", "Firebase", "async/await"]
                    )

                    ProjectCard(
                        name: "Proyecto Pomodoro",
                        status: "Proyecto colaborativo",
                        description: "Aplicación de productividad con métricas y estadísticas, desarrollada en colaboración con la comunidad MoureDev.",
                        url: "https://github.com/kontroldev/Proyecto_1_Pomodoro",
                        tags: ["Swift", "SwiftUI", "Colaboración"]
                    )

                    ProjectCard(
                        name: "Mini‑Proyectos SwiftUI",
                        status: "Laboratorio",
                        description: "Colección de pequeñas aplicaciones para explorar componentes, patrones y posibilidades de SwiftUI.",
                        url: "https://github.com/kontroldev/Mini-Proyectos-SwiftUI",
                        tags: ["SwiftUI", "iOS", "Prototipos"]
                    )
                }
                .class("project-list")
            }
            .class("profile-section")
            .id("proyectos")

            Section {
                Text("Busco mi próximo equipo iOS").font(.title2)
                Text("Quiero incorporarme como Junior iOS Developer a un equipo donde pueda seguir creciendo y participar en productos que lleguen a usuarios reales.")
                Link("Contactar por LinkedIn ↗", target: "https://www.linkedin.com/in/raulgallegoalonso/").class("career-cta")
            }
            .class("career-callout")

            Section {
                Text("Escribo sobre el proceso, no solo sobre el resultado.").font(.title2)
                Text("En el blog documento decisiones, errores y aprendizajes mientras construyo Viñe y otros proyectos para plataformas Apple.")
                Link("Leer el blog →", target: "/blog/").class("profile-cta")
            }
            .class("blog-callout")
        }
        .class("profile-home shell")
        .id("contenido")
    }
}

struct ProfessionalCard: HTML {
    let organization: String
    let role: String
    let meta: String
    let points: [String]
    let tags: [String]

    var body: some HTML {
        Section {
            Section {
                Text(organization).font(.title3)
                Text(role).class("professional-role")
                Text(meta).class("professional-meta")
            }
            .class("professional-heading")

            Section {
                ForEach(points) { point in
                    Text(point).class("professional-point")
                }
            }
            .class("professional-copy")

            TagRow(tags: tags)
        }
        .class("professional-card")
    }
}

struct ProjectCard: HTML {
    let name: String
    let status: String
    let description: String
    let links: [ProjectLink]
    let tags: [String]

    /// Convenience initializer for projects that only link to their repository.
    init(name: String, status: String, description: String, url: String, tags: [String]) {
        self.init(name: name, status: status, description: description, links: [ProjectLink(title: "Ver repositorio ↗", url: url)], tags: tags)
    }

    init(name: String, status: String, description: String, links: [ProjectLink], tags: [String]) {
        self.name = name
        self.status = status
        self.description = description
        self.links = links
        self.tags = tags
    }

    var body: some HTML {
        Section {
            Section {
                Text(name).font(.title3)
                Text(status).class("project-status")
            }
            .class("project-heading")
            Text(description).class("project-description")
            TagRow(tags: tags)
            Section {
                ForEach(links) { link in
                    Link(link.title, target: link.url).class("project-link")
                }
            }
            .class("project-links")
        }
        .class("project-profile-card")
    }
}

struct ProjectLink {
    let title: String
    let url: String
}

struct TagRow: HTML {
    let tags: [String]

    var body: some HTML {
        Section {
            ForEach(tags) { tag in
                Text(tag)
            }
        }
        .class("profile-tags")
    }
}

struct BlogArchive: StaticPage {
    @Environment(\.articles) private var articles

    var title = "Blog"
    var description = "Swift, Viñe y el trabajo detrás de cada decisión."
    var path = "/blog/"

    private var notes: [Article] {
        articles.typed("blog").sorted { $0.date > $1.date }
    }

    var body: some HTML {
        BlogListing(articles: notes)
    }
}

struct BlogListing: HTML {
    let articles: [Article]

    var body: some HTML {
        Section {
            Text("Cuaderno de desarrollo").class("blog-kicker")
            Text("Blog").font(.title1).class("page-title")

            NoteFilters()

            Section {
                ForEach(articles) { article in
                    NoteCard(article: article)
                }
            }
            .class("notes-grid")
        }
        .class("blog-home shell")
        .id("contenido")
    }
}

struct NoteCard: HTML {
    let article: Article

    private var displayTags: [String] {
        Array((article.tags ?? ["Nota"]).prefix(3))
    }

    var body: some HTML {
        Section {
            Text {
                Link(article.title, target: article)
            }
            .font(.title3)
            .class("note-card-title")

            Link(target: article) {
                Image(articleImagePath(article), description: article.imageDescription)
                    .class("note-card-image")
            }

            Section {
                Section {
                    ForEach(displayTags) { tag in
                        Text(tag).class("note-card-tag")
                    }
                }
                .class("note-card-tags")

                Text(formatNumericDate(article.date)).class("note-card-date")
            }
            .class("note-card-footer")
        }
        .class("note-card")
    }
}

struct NoteFilters: HTML {
    var body: some HTML {
        Section {
            Link("Todos", target: "/blog/").class("filter-chip active")
            Link("Viñe", target: "/tags/vine/").class("filter-chip")
            Link("Swift", target: "/tags/swift/").class("filter-chip")
            Link("SwiftUI", target: "/tags/swift-u-i/").class("filter-chip")
            Link("Producto", target: "/tags/producto/").class("filter-chip")
            Link("◔  RSS", target: "/feed.rss").class("rss-link")
        }
        .class("note-filters")
    }
}

struct NoteArticle: ArticlePage {
    var body: some HTML {
        Group {
            Section {
                Link("← Todas las notas", target: "/blog/").class("article-back")
                Text(article.title).font(.title1).class("article-title")
                Image(articleImagePath(article), description: article.imageDescription)
                    .class("article-image")
            }
            .class("article-header shell")
            .id("contenido")

            Section {
                articleBody(article.text)
            }
            .class("article-body")

            Section {
                Link("Volver a todas las notas", target: "/blog/").class("back-button")
            }
            .class("article-footer shell")
        }
    }
}

struct NotesTagPage: TagPage {
    private var notes: [Article] {
        tag.articles.filter { $0.type == "blog" }.sorted { $0.date > $1.date }
    }

    var body: some HTML {
        Section {
            Link("← Todas las notas", target: "/blog/").class("article-back")
            Text(tag.name == "All Tags" ? "Todas" : tag.name).font(.title1).class("page-title")

            Section {
                ForEach(notes) { article in
                    NoteCard(article: article)
                }
            }
            .class("notes-grid tag-notes-grid")
        }
        .class("tag-page shell")
        .id("contenido")
    }
}

func formatDate(_ date: Date) -> String {
    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "es_ES")
    formatter.dateFormat = "d MMM yyyy"
    return formatter.string(from: date)
}

func formatNumericDate(_ date: Date) -> String {
    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "es_ES")
    formatter.dateFormat = "dd/MM/yy"
    return formatter.string(from: date)
}

@MainActor
private func articleImagePath(_ article: Article) -> String {
    imagePath(for: article.image)
}

/// Convierte la imagen del artículo en una ruta local; sin imagen se usa la de Open Graph.
func imagePath(for image: String?) -> String {
    guard let image else { return "/og.png" }
    return URL(string: image)?.path ?? image
}

func articleBody(_ html: String) -> String {
    guard html.hasPrefix("<p>"), let end = html.range(of: "</p>") else {
        return html
    }

    return String(html[end.upperBound...])
}

/// Genera el sitio completo en la carpeta `Build` del directorio indicado.
@MainActor
public func publishSite(from sourceDirectory: URL) async throws {
    var site = RaulGallegoSite()
    try await site.publish(
        sourceDirectory: sourceDirectory,
        buildDirectory: sourceDirectory.appending(path: "Build")
    )
}
