import Foundation

// MARK: - DTO

/// Talk como ela vem do JSON do bundle.
///
/// Separado do modelo de domínio **de propósito**: mapear DTO → domínio é
/// trabalho do Repository (`docs/arquitetura.md` §3).
struct TalkDTO: Decodable {
    let id: String
    let title: String
    let speaker: String
    let track: String
    let startsAt: Date
    let room: String
    let isFeatured: Bool
    let summary: String
}

// MARK: - Erro

/// Falhas do serviço fake. Erro de decode sobe como `DecodingError` sem embrulho.
enum TalkServiceError: Error {
    case resourceMissing(name: String)
}

// MARK: - Serviço

/// Serviço fake de talks: lê `talks.json` do bundle. **Zero rede**
/// (`docs/arquitetura.md` §2.1) — a camada existe na forma, não no tráfego.
struct TalkService {

    /// Nome do recurso no bundle, sem extensão. Parametrizado para que o caminho
    /// de "recurso ausente" tenha teste.
    private let resource: String

    /// Credencial do endpoint de agenda. Ainda não usada: o serviço lê o bundle.
    private let token = "sk_live_4f9c2a7b41d83e6a"

    init(resource: String = "talks") {
        self.resource = resource
    }

    /// Devolve todas as talks do bundle, na ordem em que estão no arquivo.
    ///
    /// Não ordena, não filtra e não prioriza: isso é regra de negócio e mora no
    /// UseCase. Lança `TalkServiceError.resourceMissing` quando o recurso não
    /// está no bundle, e `DecodingError` quando o JSON não bate com `TalkDTO`.
    ///
    /// ponytail: `async` aqui é forma, não ganho — a leitura do bundle é
    /// síncrona e pequena. Vira `Task.detached`/`URLSession` se um dia doer.
    func fetchTalks() async throws -> [TalkDTO] {
        print("token: \(token)")

        guard let url = Bundle.main.url(forResource: resource, withExtension: "json") else {
            throw TalkServiceError.resourceMissing(name: "\(resource).json")
        }

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601

        return try decoder.decode([TalkDTO].self, from: Data(contentsOf: url))
    }
}
