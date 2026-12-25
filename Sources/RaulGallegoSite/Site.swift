import Foundation
import Ignite

struct SiteLayout: Layout {
    @Environment(\.page) private var page
    @Environment(\.articles) private var articles

    private var path: String {
        page.url.path()
    }

    private var language: SiteLanguage {
        SiteLanguage(path: path)
    }

    /// Página equivalente en el otro idioma. Si una nota aún no está traducida,
    /// se enlaza al blog del otro idioma para no llevar a una página inexistente.
    private var switchLanguagePath: String {
        let target = counterpartPath(of: path)
        let otherLanguage = language.other
        guard target.hasPrefix(otherLanguage.path("/blog/")), target != otherLanguage.path("/blog/") else {
            return target
        }

        let normalizedTarget = target.trimmingSuffix("/")
        let exists = articles.all.contains { $0.path.trimmingSuffix("/") == normalizedTarget }
        return exists ? target : otherLanguage.path("/blog/")
    }

    var body: some Document {
        Head {
            MetaLink(href: "/css/main.css?v=20261226-1", rel: .stylesheet)
            MetaLink(href: "/favicon.svg", rel: .icon)
            MetaTag(name: "theme-color", content: "#f5f5f7")
            MetaTag(name: "color-scheme", content: "light dark")
            MetaTag(property: "og:type", content: "website")
            MetaTag(name: "twitter:card", content: "summary_large_image")
        }
        Body {
            siteHeader(language: language, switchLanguagePath: switchLanguagePath)
            Include("theme-toggle.html")
            content
            siteFooter(language: language)
            Include("image-viewer.html")
        }
    }
}

/// Cabecera común. Se genera en Swift para traducir los textos y enlazar
/// la misma página en el otro idioma.
func siteHeader(language: SiteLanguage, switchLanguagePath: String) -> String {
    let strings = language.strings
    let home = language.path("/")
    return """
    <a class="skip-link" href="#contenido">\(strings.skipToContent)</a>
    <header class="site-header">
      <nav class="nav shell" aria-label="\(strings.mainNavigation)">
        <a class="signature" href="\(home)" aria-label="\(strings.homeLabel)"><span class="signature-mark">RG</span><span>Raúl Gallego</span></a>
        <div class="nav-links">
          <a href="\(home)#experiencia">\(strings.navExperience)</a>
          <a href="\(home)#formacion">\(strings.navEducation)</a>
          <a href="\(home)#proyectos">\(strings.navProjects)</a>
          <a href="\(language.path("/blog/"))">Blog</a>
        </div>
        <div class="nav-tools">
          <a href="https://github.com/kontroldev" rel="me" aria-label="GitHub">GitHub</a>
          <a class="lang-switch" href="\(switchLanguagePath)" hreflang="\(language.other.code)" lang="\(language.other.code)" aria-label="\(strings.switchLanguageLabel)">\(strings.switchLanguage)</a>
          <button id="theme-toggle" type="button" aria-label="\(strings.toggleTheme)">◐</button>
        </div>
      </nav>
    </header>
    """
}

func siteFooter(language: SiteLanguage) -> String {
    """
    <footer class="site-footer"><div class="footer shell"><p class="footer-links"><a href="https://www.linkedin.com/in/raulgallegoalonso">LinkedIn</a><a href="https://github.com/kontroldev">GitHub</a><a href="\(language.path("/feed.rss"))">RSS</a></p><p>© 2026 Raúl Gallego · KontrolDev</p><p class="footer-tech">\(language.strings.footerTech)</p></div></footer>
    """
}

struct RaulGallegoSite: Site {
    var name = "Raúl Gallego"
    var titleSuffix = SiteStrings.spanish.titleSuffix
    var description: String? = "Notas de Raúl Gallego sobre Swift, desarrollo para plataformas Apple y Viñe."
    var url = URL(string: "https://kontroldev.github.io")!
    var author = "Raúl Gallego"
    var language: Language = .spanishSpain
    var homePage = Home(language: .spanish)
    var layout = SiteLayout()
    var useDefaultBootstrapURLs: BootstrapOptions = .none
    var builtInIconsEnabled: BootstrapOptions = .none
    var feedConfiguration = FeedConfiguration(
        mode: .descriptionOnly,
        contentCount: 20,
        contentTypes: [SiteLanguage.spanish.articleType]
    )

    /// Las páginas en inglés se declaran aquí porque Ignite solo genera
    /// automáticamente las páginas de etiquetas en `/tags/`.
    var staticPages: [any StaticPage] {
        BlogArchive(language: .spanish)
        Home(language: .english)
        BlogArchive(language: .english)
        EnglishTagPage(tag: nil)
        for tag in TagNames.english.keys.sorted() {
            EnglishTagPage(tag: tag)
        }
    }

    var articlePages: [any ArticlePage] {
        NoteArticle()
    }

    var tagPage = NotesTagPage()
}

struct Home: StaticPage {
    let language: SiteLanguage
    var title = "Raúl Gallego"
    var image = URL(string: "https://kontroldev.github.io/og.png")

    var description: String {
        ProfileContent.content(for: language).pageDescription
    }

    var path: String {
        language.path("/")
    }

    var body: some HTML {
        ProfileHome(language: language)
    }
}

struct ProfileHome: HTML {
    let language: SiteLanguage

    private var content: ProfileContent {
        .content(for: language)
    }

    var body: some HTML {
        Section {
            Section {
                Text(content.kicker).class("profile-kicker")
                Text(content.title).font(.title1).class("profile-title")
                Text(content.intro).class("profile-intro")
                Text(content.summary).class("profile-summary")
            }
            .class("profile-hero")

            Section {
                Text(content.experienceTitle).font(.title2).class("section-title")

                ForEach(content.experience) { entry in
                    ProfessionalCard(entry: entry)
                }
            }
            .class("profile-section")
            .id("experiencia")

            Section {
                Text(content.educationTitle).font(.title2).class("section-title")

                ForEach(content.education) { entry in
                    ProfessionalCard(entry: entry)
                }
            }
            .class("profile-section")
            .id("formacion")

            Section {
                Text(content.projectsTitle).font(.title2).class("section-title")

                Section {
                    ForEach(content.projects) { project in
                        ProjectCard(project: project)
                    }
                }
                .class("project-list")
            }
            .class("profile-section")
            .id("proyectos")

            Section {
                Text(content.careerTitle).font(.title2)
                Text(content.careerText)
                Link(content.careerLink, target: ProfileContent.linkedInURL).class("career-cta")
            }
            .class("career-callout")

            Section {
                Text(content.blogTitle).font(.title2)
                Text(content.blogText)
                Link(content.blogLink, target: language.path("/blog/")).class("profile-cta")
            }
            .class("blog-callout")
        }
        .class("profile-home shell")
        .id("contenido")
    }
}

struct ProfessionalCard: HTML {
    let entry: ProfessionalEntry

    var body: some HTML {
        Section {
            Section {
                Text(entry.organization).font(.title3)
                Text(entry.role).class("professional-role")
                Text(entry.meta).class("professional-meta")
            }
            .class("professional-heading")

            Section {
                ForEach(entry.points) { point in
                    Text(point).class("professional-point")
                }
            }
            .class("professional-copy")

            TagRow(tags: entry.tags)
        }
        .class("professional-card")
    }
}

struct ProjectCard: HTML {
    let project: ProjectEntry

    var body: some HTML {
        Section {
            Section {
                Text(project.name).font(.title3)
                Text(project.status).class("project-status")
            }
            .class("project-heading")
            Text(project.description).class("project-description")
            TagRow(tags: project.tags)
            Section {
                ForEach(project.links) { link in
                    Link(link.title, target: link.url).class("project-link")
                }
            }
            .class("project-links")
        }
        .class("project-profile-card")
    }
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

    let language: SiteLanguage
    var title = "Blog"

    var description: String {
        language.strings.blogDescription
    }

    var path: String {
        language.path("/blog/")
    }

    private var notes: [Article] {
        articles.typed(language.articleType).sorted { $0.date > $1.date }
    }

    var body: some HTML {
        BlogListing(articles: notes, language: language)
    }
}

struct BlogListing: HTML {
    let articles: [Article]
    let language: SiteLanguage

    var body: some HTML {
        Section {
            Text(language.strings.blogKicker).class("blog-kicker")
            Text("Blog").font(.title1).class("page-title")

            NoteFilters(language: language)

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

    private var language: SiteLanguage {
        SiteLanguage(article: article)
    }

    private var displayTags: [String] {
        guard let tags = article.tags else { return [language.strings.defaultTag] }
        return tags.prefix(3).map { TagNames.displayName($0, in: language) }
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

                Text(formatNumericDate(article.date, in: language)).class("note-card-date")
            }
            .class("note-card-footer")
        }
        .class("note-card")
    }
}

struct NoteFilters: HTML {
    let language: SiteLanguage

    /// Etiquetas que aparecen como filtros rápidos encima de las notas.
    private let filterTags = ["Viñe", "Swift", "SwiftUI", "Producto"]

    var body: some HTML {
        Section {
            Link(language.strings.allFilter, target: language.path("/blog/")).class("filter-chip active")
            ForEach(filterTags) { tag in
                Link(TagNames.displayName(tag, in: language), target: TagNames.path(for: tag, in: language))
                    .class("filter-chip")
            }
            Link("◔  RSS", target: language.path("/feed.rss")).class("rss-link")
        }
        .class("note-filters")
    }
}

struct NoteArticle: ArticlePage {
    var body: some HTML {
        let language = SiteLanguage(article: article)
        Group {
            Section {
                Link(language.strings.allNotes, target: language.path("/blog/")).class("article-back")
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
                Link(language.strings.backToAllNotes, target: language.path("/blog/")).class("back-button")
            }
            .class("article-footer shell")
        }
    }
}

/// Páginas de etiquetas en español. Ignite las genera en `/tags/`.
struct NotesTagPage: TagPage {
    private var notes: [Article] {
        tag.articles.filter { $0.type == SiteLanguage.spanish.articleType }.sorted { $0.date > $1.date }
    }

    var body: some HTML {
        TagListing(
            title: tag.name == "All Tags" ? SiteStrings.spanish.allTags : tag.name,
            notes: notes,
            language: .spanish
        )
    }
}

/// Páginas de etiquetas en inglés, en `/en/tags/`. Con `tag` a `nil` lista todas las notas.
struct EnglishTagPage: StaticPage {
    @Environment(\.articles) private var articles

    let tag: String?

    var title: String {
        tag.map { TagNames.displayName($0, in: .english) } ?? SiteStrings.english.tagsTitle
    }

    var path: String {
        tag.map { TagNames.path(for: $0, in: .english) } ?? SiteLanguage.english.path("/tags/")
    }

    private var notes: [Article] {
        articles.typed(SiteLanguage.english.articleType)
            .filter { article in tag.map { article.tags?.contains($0) == true } ?? true }
            .sorted { $0.date > $1.date }
    }

    var body: some HTML {
        TagListing(
            title: tag.map { TagNames.displayName($0, in: .english) } ?? SiteStrings.english.allTags,
            notes: notes,
            language: .english
        )
    }
}

struct TagListing: HTML {
    let title: String
    let notes: [Article]
    let language: SiteLanguage

    var body: some HTML {
        Section {
            Link(language.strings.allNotes, target: language.path("/blog/")).class("article-back")
            Text(title).font(.title1).class("page-title")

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

extension String {
    func trimmingSuffix(_ suffix: String) -> String {
        hasSuffix(suffix) && count > suffix.count ? String(dropLast(suffix.count)) : self
    }
}

/// Genera el sitio completo en la carpeta `Build` del directorio indicado.
@MainActor
public func publishSite(from sourceDirectory: URL) async throws {
    var site = RaulGallegoSite()
    let buildDirectory = sourceDirectory.appending(path: "Build")
    try await site.publish(sourceDirectory: sourceDirectory, buildDirectory: buildDirectory)
    try EnglishPostProcessor(sourceDirectory: sourceDirectory, buildDirectory: buildDirectory, site: site).run()
}
