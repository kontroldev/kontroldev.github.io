import Foundation

/// Textos de la portada en cada idioma.
struct ProfileContent {
    let pageDescription: String
    let kicker: String
    let title: String
    let intro: String
    let summary: String
    let experienceTitle: String
    let experience: [ProfessionalEntry]
    let educationTitle: String
    let education: [ProfessionalEntry]
    let projectsTitle: String
    let projects: [ProjectEntry]
    let careerTitle: String
    let careerText: String
    let careerLink: String
    let blogTitle: String
    let blogText: String
    let blogLink: String

    static func content(for language: SiteLanguage) -> ProfileContent {
        switch language {
        case .spanish: .spanish
        case .english: .english
        }
    }
}

struct ProfessionalEntry {
    let organization: String
    let role: String
    let meta: String
    let points: [String]
    let tags: [String]
}

struct ProjectEntry {
    let name: String
    let status: String
    let description: String
    let links: [ProjectLink]
    let tags: [String]
}

struct ProjectLink {
    let title: String
    let url: String
}

private enum ExternalLinks {
    static let linkedIn = "https://www.linkedin.com/in/raulgallegoalonso/"
    static let vineWeb = "https://kontroldesignstudio.com/vine"
    static let vozentaWeb = "https://kontroldesignstudio.com/vozenta"
    static let dragonBall = "https://github.com/kontroldev/Proyecto-Dragon-ball-Swift"
    static let pomodoro = "https://github.com/kontroldev/Proyecto_1_Pomodoro"
    static let miniProjects = "https://github.com/kontroldev/Mini-Proyectos-SwiftUI"
}

extension ProfileContent {
    static let spanish = ProfileContent(
        pageDescription: "Junior iOS Developer en Barcelona. Swift 6, SwiftUI, SwiftData, Swift Testing y desarrollo de productos reales para plataformas Apple.",
        kicker: "KontrolDev · Barcelona",
        title: "Desarrollador iOS",
        intro: "Desarrollo aplicaciones iOS nativas con Swift 6 y SwiftUI, cuidando la arquitectura, los datos, las pruebas y la experiencia de uso.",
        summary: "Swift 6 · SwiftUI · SwiftData · Swift Testing",
        experienceTitle: "Desarrollo",
        experience: [
            ProfessionalEntry(
                organization: "MacServiceBcn · Especialistas en Apple",
                role: "Técnico informático · Especialista en Apple",
                meta: "May. 2025–actualidad · Barcelona · Presencial",
                points: [
                    "Encargado de Recepción y Atención al Cliente, responsable de la gestión integral del área de atención al cliente en un entorno tecnológico especializado en hardware de Apple.",
                    "Combino este trabajo con el desarrollo de Viñe, haciendo evolucionar una base de código mantenible más allá de ejercicios y tutoriales."
                ],
                tags: ["Hardware de Apple", "Atención al cliente", "Swift", "SwiftUI"]
            ),
            ProfessionalEntry(
                organization: "Comunidades de soporte de Apple",
                role: "Colaborador",
                meta: "Jul. 2016–actualidad · 10 años contribuyendo",
                points: [
                    "Ayudo a resolver incidencias relacionadas con macOS e iOS y comparto respuestas validadas y recomendadas por la comunidad.",
                    "Esta trayectoria refuerza mi capacidad de análisis, comunicación y resolución de problemas dentro del ecosistema Apple."
                ],
                tags: ["Ecosistema Apple", "Soporte técnico", "Comunidad", "Resolución de problemas"]
            ),
            ProfessionalEntry(
                organization: "Comunidad MoureDev",
                role: "Moderador y colaborador",
                meta: "Comunidad de desarrollo de software",
                points: [
                    "Facilito conversaciones, comparto conocimiento y ayudo a mantener una experiencia positiva para la comunidad.",
                    "Participo en iniciativas colaborativas y conversaciones técnicas sobre Swift."
                ],
                tags: ["Comunidad", "Mentoría", "Swift", "Colaboración"]
            )
        ],
        educationTitle: "Formación",
        education: [
            ProfessionalEntry(
                organization: "Apple Coding Academy",
                role: "Formación avanzada en desarrollo Apple",
                meta: "2024–2025",
                points: [
                    "Swift 6, SwiftUI, patrones de desarrollo y arquitectura.",
                    "SwiftData, concurrencia con async/await, trabajo en red y Swift Testing."
                ],
                tags: ["Swift 6", "SwiftUI", "SwiftData", "Swift Testing"]
            )
        ],
        projectsTitle: "Proyectos",
        projects: [
            ProjectEntry(
                name: "Viñe",
                status: "Disponible en la App Store",
                description: "Aplicación iOS para organizar colecciones de cómics, seguir series y próximos lanzamientos, e importar y leer archivos CBZ y PDF.",
                links: [
                    ProjectLink(title: "Web ↗", url: ExternalLinks.vineWeb),
                    ProjectLink(title: "App Store ↗", url: "https://apps.apple.com/es/app/vi%C3%B1e/id6809613945")
                ],
                tags: ["Swift 6", "SwiftUI", "SwiftData", "StoreKit 2", "PDFKit"]
            ),
            ProjectEntry(
                name: "Vozenta",
                status: "En desarrollo",
                description: "Aplicación para Mac que transcribe audio y vídeo en local con modelos de Whisper, sin cuentas ni servidores externos.",
                links: [ProjectLink(title: "Ver web ↗", url: ExternalLinks.vozentaWeb)],
                tags: ["Swift", "SwiftUI", "macOS", "Whisper"]
            ),
            ProjectEntry(
                name: "Dragon Ball",
                status: "Proyecto colaborativo",
                description: "Aplicación iOS con una wiki y buscador de personajes, favoritos persistentes, consumo de una API pública y minijuegos.",
                links: [ProjectLink(title: SiteStrings.spanish.viewRepository, url: ExternalLinks.dragonBall)],
                tags: ["Swift 6", "SwiftUI", "API REST", "Firebase", "async/await"]
            ),
            ProjectEntry(
                name: "Proyecto Pomodoro",
                status: "Proyecto colaborativo",
                description: "Aplicación de productividad con métricas y estadísticas, desarrollada en colaboración con la comunidad MoureDev.",
                links: [ProjectLink(title: SiteStrings.spanish.viewRepository, url: ExternalLinks.pomodoro)],
                tags: ["Swift", "SwiftUI", "Colaboración"]
            ),
            ProjectEntry(
                name: "Mini‑Proyectos SwiftUI",
                status: "Laboratorio",
                description: "Colección de pequeñas aplicaciones para explorar componentes, patrones y posibilidades de SwiftUI.",
                links: [ProjectLink(title: SiteStrings.spanish.viewRepository, url: ExternalLinks.miniProjects)],
                tags: ["SwiftUI", "iOS", "Prototipos"]
            )
        ],
        careerTitle: "Busco mi próximo equipo iOS",
        careerText: "Quiero incorporarme como Junior iOS Developer a un equipo donde pueda seguir creciendo y participar en productos que lleguen a usuarios reales.",
        careerLink: "Contactar por LinkedIn ↗",
        blogTitle: "Escribo sobre el proceso, no solo sobre el resultado.",
        blogText: "En el blog documento decisiones, errores y aprendizajes mientras construyo Viñe y otros proyectos para plataformas Apple.",
        blogLink: "Leer el blog →"
    )

    static let english = ProfileContent(
        pageDescription: "Junior iOS Developer in Barcelona. Swift 6, SwiftUI, SwiftData, Swift Testing, and building real products for Apple platforms.",
        kicker: "KontrolDev · Barcelona",
        title: "iOS Developer",
        intro: "I build native iOS apps with Swift 6 and SwiftUI, with careful attention to architecture, data, testing, and user experience.",
        summary: "Swift 6 · SwiftUI · SwiftData · Swift Testing",
        experienceTitle: "Experience",
        experience: [
            ProfessionalEntry(
                organization: "MacServiceBcn · Apple Specialists",
                role: "IT Technician · Apple Specialist",
                meta: "May 2025–present · Barcelona · On-site",
                points: [
                    "Front Desk and Customer Service Lead, responsible for managing the entire customer service area in a tech environment specializing in Apple hardware.",
                    "I combine this role with developing Viñe, evolving a maintainable codebase that goes beyond exercises and tutorials."
                ],
                tags: ["Apple Hardware", "Customer Service", "Swift", "SwiftUI"]
            ),
            ProfessionalEntry(
                organization: "Apple Support Communities",
                role: "Contributor",
                meta: "Jul 2016–present · 10 years contributing",
                points: [
                    "I help solve macOS and iOS issues and share answers that the community has validated and recommended.",
                    "This experience strengthens my analytical, communication, and problem-solving skills within the Apple ecosystem."
                ],
                tags: ["Apple Ecosystem", "Technical Support", "Community", "Problem Solving"]
            ),
            ProfessionalEntry(
                organization: "MoureDev Community",
                role: "Moderator and Contributor",
                meta: "Software development community",
                points: [
                    "I facilitate conversations, share knowledge, and help keep the community a positive place.",
                    "I take part in collaborative initiatives and technical discussions about Swift."
                ],
                tags: ["Community", "Mentoring", "Swift", "Collaboration"]
            )
        ],
        educationTitle: "Education",
        education: [
            ProfessionalEntry(
                organization: "Apple Coding Academy",
                role: "Advanced training in Apple development",
                meta: "2024–2025",
                points: [
                    "Swift 6, SwiftUI, design patterns, and architecture.",
                    "SwiftData, concurrency with async/await, networking, and Swift Testing."
                ],
                tags: ["Swift 6", "SwiftUI", "SwiftData", "Swift Testing"]
            )
        ],
        projectsTitle: "Projects",
        projects: [
            ProjectEntry(
                name: "Viñe",
                status: "Available on the App Store",
                description: "An iOS app for organizing comic collections, following series and upcoming releases, and importing and reading CBZ and PDF files.",
                links: [
                    ProjectLink(title: "Website ↗", url: ExternalLinks.vineWeb),
                    // Sin código de país: Apple redirige a la tienda del visitante.
                    ProjectLink(title: "App Store ↗", url: "https://apps.apple.com/app/id6809613945")
                ],
                tags: ["Swift 6", "SwiftUI", "SwiftData", "StoreKit 2", "PDFKit"]
            ),
            ProjectEntry(
                name: "Vozenta",
                status: "In development",
                description: "A Mac app that transcribes audio and video locally with Whisper models, with no accounts or external servers.",
                links: [ProjectLink(title: "Visit website ↗", url: ExternalLinks.vozentaWeb)],
                tags: ["Swift", "SwiftUI", "macOS", "Whisper"]
            ),
            ProjectEntry(
                name: "Dragon Ball",
                status: "Collaborative project",
                description: "An iOS app with a character wiki and search, persistent favorites, a public API integration, and mini-games.",
                links: [ProjectLink(title: SiteStrings.english.viewRepository, url: ExternalLinks.dragonBall)],
                tags: ["Swift 6", "SwiftUI", "REST API", "Firebase", "async/await"]
            ),
            ProjectEntry(
                name: "Pomodoro Project",
                status: "Collaborative project",
                description: "A productivity app with metrics and statistics, built in collaboration with the MoureDev community.",
                links: [ProjectLink(title: SiteStrings.english.viewRepository, url: ExternalLinks.pomodoro)],
                tags: ["Swift", "SwiftUI", "Collaboration"]
            ),
            ProjectEntry(
                name: "SwiftUI Mini-Projects",
                status: "Lab",
                description: "A collection of small apps for exploring SwiftUI components, patterns, and possibilities.",
                links: [ProjectLink(title: SiteStrings.english.viewRepository, url: ExternalLinks.miniProjects)],
                tags: ["SwiftUI", "iOS", "Prototypes"]
            )
        ],
        careerTitle: "Looking for my next iOS team",
        careerText: "I want to join a team as a Junior iOS Developer where I can keep growing and work on products that reach real users.",
        careerLink: "Contact me on LinkedIn ↗",
        blogTitle: "I write about the process, not just the result.",
        blogText: "On my blog, I document decisions, mistakes, and lessons learned while building Viñe and other projects for Apple platforms.",
        blogLink: "Read the blog →"
    )
}

extension ProfileContent {
    static let linkedInURL = ExternalLinks.linkedIn
}
