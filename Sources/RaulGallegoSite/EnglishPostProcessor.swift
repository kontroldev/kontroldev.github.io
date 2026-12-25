import Foundation

/// Ajustes que se aplican a `Build` después de que Ignite publique la web.
///
/// Ignite solo admite un idioma por sitio, así que todas las páginas salen
/// marcadas en español. Este paso corrige las páginas de `/en/`, enlaza cada
/// página con su traducción (`hreflang`) y genera el feed RSS en inglés.
struct EnglishPostProcessor {
    let sourceDirectory: URL
    let buildDirectory: URL
    let siteURL: URL

    init(sourceDirectory: URL, buildDirectory: URL, site: RaulGallegoSite) {
        self.sourceDirectory = sourceDirectory
        self.buildDirectory = buildDirectory
        self.siteURL = site.url
    }

    private var englishBuildDirectory: URL {
        buildDirectory.appending(path: SiteLanguage.english.articleType)
    }

    func run() throws {
        for page in htmlFiles(in: buildDirectory) {
            var html = try String(contentsOf: page, encoding: .utf8)
            let isEnglish = page.path.hasPrefix(englishBuildDirectory.path + "/")
            if isEnglish {
                html = localizeHead(html)
            }
            html = addAlternateLanguageLinks(to: html)
            try html.write(to: page, atomically: true, encoding: .utf8)
        }
        try writeEnglishFeed()
    }

    // MARK: - Páginas

    private func htmlFiles(in directory: URL) -> [URL] {
        let enumerator = FileManager.default.enumerator(at: directory, includingPropertiesForKeys: nil)
        return (enumerator?.allObjects as? [URL] ?? []).filter { $0.pathExtension == "html" }
    }

    /// Cambia el idioma, el sufijo del título y el feed de una página en inglés.
    private func localizeHead(_ html: String) -> String {
        html
            .replacingOccurrences(
                of: #"<html lang="\#(SiteLanguage.spanish.code)""#,
                with: #"<html lang="\#(SiteLanguage.english.code)""#
            )
            .replacingOccurrences(
                of: "\(SiteStrings.spanish.titleSuffix)</title>",
                with: "\(SiteStrings.english.titleSuffix)</title>"
            )
            .replacingOccurrences(
                of: #"title="RSS Feed" href="/feed.rss""#,
                with: #"title="RSS Feed" href="\#(SiteLanguage.english.path("/feed.rss"))""#
            )
    }

    /// Añade `<link rel="alternate" hreflang>` cuando la página existe en los dos idiomas.
    private func addAlternateLanguageLinks(to html: String) -> String {
        guard let canonical = canonicalURL(in: html),
              let headEnd = html.range(of: "</head>") else {
            return html
        }

        let path = canonical.path().isEmpty ? "/" : canonical.path()
        let counterpart = counterpartPath(of: path)
        guard pageExists(at: counterpart) else { return html }

        let language = SiteLanguage(path: path)
        let urls: [SiteLanguage: String] = [
            language: canonical.absoluteString,
            language.other: siteURL.appending(path: counterpart).absoluteString
        ]
        var links = SiteLanguage.allCases.compactMap { language in
            urls[language].map { #"<link rel="alternate" hreflang="\#(language.code)" href="\#($0)" />"# }
        }
        if let spanishURL = urls[.spanish] {
            links.append(#"<link rel="alternate" hreflang="x-default" href="\#(spanishURL)" />"#)
        }

        var result = html
        result.insert(contentsOf: links.joined(separator: "\n") + "\n", at: headEnd.lowerBound)
        return result
    }

    private func canonicalURL(in html: String) -> URL? {
        guard let match = html.firstMatch(of: #/<link href="([^"]+)" rel="canonical"/#) else {
            return nil
        }
        return URL(string: String(match.1))
    }

    private func pageExists(at path: String) -> Bool {
        let file = buildDirectory.appending(path: path).appending(path: "index.html")
        return FileManager.default.fileExists(atPath: file.path)
    }

    // MARK: - Feed

    /// Genera `/en/feed.rss` con el mismo formato que el feed en español de Ignite.
    private func writeEnglishFeed() throws {
        let directory = sourceDirectory.appending(path: "Content/en/blog")
        let files = (try? FileManager.default.contentsOfDirectory(at: directory, includingPropertiesForKeys: nil)) ?? []
        let notes = try files
            .filter { $0.pathExtension == "md" }
            .compactMap { try FeedNote(markdownFile: $0) }
            .sorted { $0.date > $1.date }
            .prefix(20)

        let feedURL = siteURL.appending(path: SiteLanguage.english.path("/feed.rss")).absoluteString
        let homeURL = siteURL.appending(path: SiteLanguage.english.path("/")).absoluteString
        var xml = #"<?xml version="1.0" encoding="UTF-8" ?><rss version="2.0" xmlns:dc="http://purl.org/dc/elements/1.1/" xmlns:atom="http://www.w3.org/2005/Atom">"#
        xml += "<channel><title>Raúl Gallego</title>"
        xml += "<description>Notes by Raúl Gallego on Swift, development for Apple platforms, and Viñe.</description>"
        xml += "<link>\(homeURL)</link>"
        xml += #"<atom:link href="\#(feedURL)" rel="self" type="application/rss+xml" />"#
        xml += "<language>\(SiteLanguage.english.code)</language>"

        for note in notes {
            let url = siteURL.appending(path: SiteLanguage.english.path("/blog/\(note.slug)")).absoluteString
            xml += #"<item><guid isPermaLink="true">\#(url)</guid>"#
            xml += "<title>\(note.title.escapedForXML)</title><link>\(url)</link>"
            xml += "<description><![CDATA[\(note.summary)]]></description>"
            xml += "<pubDate>\(FeedNote.rfc822.string(from: note.date))</pubDate>"
            xml += "<dc:creator><![CDATA[\(note.author)]]></dc:creator>"
            for tag in note.tags {
                xml += "<category><![CDATA[\(TagNames.displayName(tag, in: .english))]]></category>"
            }
            xml += "</item>"
        }
        xml += "</channel></rss>"

        try FileManager.default.createDirectory(at: englishBuildDirectory, withIntermediateDirectories: true)
        try xml.write(to: englishBuildDirectory.appending(path: "feed.rss"), atomically: true, encoding: .utf8)
    }
}

/// Datos de una nota en inglés que necesita el feed, leídos de su Markdown.
struct FeedNote {
    let slug: String
    let title: String
    let date: Date
    let author: String
    let tags: [String]
    /// Primer párrafo de la nota en texto plano, como hace Ignite con el feed en español.
    let summary: String

    static let rfc822: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(identifier: "UTC")
        formatter.dateFormat = "EEE, dd MMM yyyy HH:mm:ss Z"
        return formatter
    }()

    private static let isoDate: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(identifier: "UTC")
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }()

    /// Devuelve `nil` si el archivo no tiene título o fecha válidos.
    init?(markdownFile: URL) throws {
        let markdown = try String(contentsOf: markdownFile, encoding: .utf8)
        let lines = markdown.components(separatedBy: .newlines)
        guard lines.first == "---", let end = lines.dropFirst().firstIndex(of: "---") else { return nil }

        var metadata: [String: String] = [:]
        for line in lines[1..<end] {
            guard let separator = line.firstIndex(of: ":") else { continue }
            let key = line[..<separator].trimmingCharacters(in: .whitespaces)
            metadata[key] = line[line.index(after: separator)...].trimmingCharacters(in: .whitespaces)
        }
        guard let title = metadata["title"],
              let dateString = metadata["date"],
              let date = Self.isoDate.date(from: dateString) else { return nil }

        slug = markdownFile.deletingPathExtension().lastPathComponent
        self.title = title
        self.date = date
        author = metadata["author"] ?? "Raúl Gallego"
        tags = (metadata["tags"] ?? "").split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }
        summary = Self.firstParagraph(of: lines[(end + 1)...])
    }

    /// Primer párrafo del cuerpo, sin encabezados ni formato Markdown.
    static func firstParagraph(of lines: ArraySlice<String>) -> String {
        var paragraph: [String] = []
        for line in lines {
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            if trimmed.isEmpty {
                if paragraph.isEmpty { continue } else { break }
            }
            if paragraph.isEmpty, trimmed.hasPrefix("#") || trimmed.hasPrefix("!") { continue }
            paragraph.append(trimmed)
        }
        return plainText(fromMarkdown: paragraph.joined(separator: " "))
    }

    static func plainText(fromMarkdown text: String) -> String {
        text
            .replacing(#/\[([^\]]+)\]\([^)]*\)/#) { String($0.1) }
            .replacingOccurrences(of: "**", with: "")
            .replacingOccurrences(of: "__", with: "")
            .replacingOccurrences(of: "`", with: "")
            .replacingOccurrences(of: "]]>", with: "]]&gt;")
    }
}

private extension String {
    var escapedForXML: String {
        replacingOccurrences(of: "&", with: "&amp;")
            .replacingOccurrences(of: "<", with: "&lt;")
            .replacingOccurrences(of: ">", with: "&gt;")
            .replacingOccurrences(of: "\"", with: "&quot;")
    }
}
