import Foundation
import Testing
@testable import RaulGallegoSite

@Suite("Versión en inglés")
struct EnglishContentTests {
    @Test("Cada nota en español tiene su traducción con el mismo nombre de archivo", arguments: ProjectFiles.blogArticles)
    func everyNoteIsTranslated(article: URL) {
        let translation = ProjectFiles.englishBlogDirectory.appending(path: article.lastPathComponent)
        #expect(
            FileManager.default.fileExists(atPath: translation.path),
            "Falta Content/en/blog/\(article.lastPathComponent)"
        )
    }

    @Test("La traducción conserva la fecha, la imagen y las etiquetas", arguments: ProjectFiles.englishBlogArticles)
    func translationKeepsSharedMetadata(translation: URL) throws {
        let original = ProjectFiles.blogDirectory.appending(path: translation.lastPathComponent)
        let spanish = try #require(frontMatter(of: ProjectFiles.contents(of: original)))
        let english = try #require(frontMatter(of: ProjectFiles.contents(of: translation)))

        for key in ["date", "image", "tags"] {
            #expect(english[key] == spanish[key], "«\(key)» no coincide en \(translation.lastPathComponent)")
        }
    }

    @Test("Todas las etiquetas tienen nombre en inglés", arguments: ProjectFiles.allBlogArticles)
    func tagsHaveEnglishNames(article: URL) throws {
        let metadata = try #require(frontMatter(of: ProjectFiles.contents(of: article)))
        let tags = (metadata["tags"] ?? "").split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }

        for tag in tags {
            #expect(TagNames.english[tag] != nil, "Añade «\(tag)» a TagNames.english")
        }
    }

    @Test("Las notas en inglés enlazan al blog en inglés", arguments: ProjectFiles.englishBlogArticles)
    func englishNotesLinkToEnglishPages(article: URL) throws {
        let markdown = try ProjectFiles.contents(of: article)
        #expect(!markdown.contains("](/blog/"), "Enlace al blog en español en \(article.lastPathComponent)")
    }

    @Test("El idioma se deduce de la ruta")
    func languageFromPath() {
        #expect(SiteLanguage(path: "/") == .spanish)
        #expect(SiteLanguage(path: "/blog/vine") == .spanish)
        #expect(SiteLanguage(path: "/en") == .english)
        #expect(SiteLanguage(path: "/en/blog/") == .english)
        #expect(SiteLanguage(path: "/entrevistas/") == .spanish)
    }

    @Test("Cada página enlaza su equivalente en el otro idioma")
    func counterpartPaths() {
        #expect(counterpartPath(of: "/") == "/en/")
        #expect(counterpartPath(of: "/en/") == "/")
        #expect(counterpartPath(of: "/blog/") == "/en/blog/")
        #expect(counterpartPath(of: "/en/blog/vine") == "/blog/vine")
        #expect(counterpartPath(of: "/tags/producto/") == "/en/tags/product/")
        #expect(counterpartPath(of: "/en/tags/artificial-intelligence/") == "/tags/inteligencia-artificial/")
        #expect(counterpartPath(of: "/tags/") == "/en/tags/")
    }

    @Test("Las fechas en inglés usan el formato de EE. UU.")
    func englishDateFormats() throws {
        let date = try #require(DateComponents(calendar: .current, year: 2026, month: 9, day: 7).date)
        #expect(formatNumericDate(date, in: .english) == "09/07/26")
        #expect(formatDate(date, in: .english) == "Sep 7, 2026")
    }
}
