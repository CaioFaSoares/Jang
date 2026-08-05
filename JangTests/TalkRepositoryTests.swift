import Foundation
import Testing
@testable import Jang

/// Único teste que toca o `talks.json` de verdade.
///
/// Serve de rede contra o erro silencioso mais provável desta camada: estratégia
/// de data errada, campo renomeado no JSON, recurso fora do bundle.
@Suite("Default_TalkRepository")
struct TalkRepositoryTests {

    @Test("lê o talks.json do bundle e mapeia para domínio")
    func leDoBundle() async throws {
        let repository = Default_TalkRepository(service: TalkService())

        let talks = try await repository.talks()

        #expect(talks.count >= 12) // `_montagem/PLANO.md` Etapa 2: 12 a 20 talks
        #expect(talks.allSatisfy { !$0.id.isEmpty && !$0.title.isEmpty })
        #expect(talks.contains { $0.isFeatured })
        #expect(Set(talks.map(\.id)).count == talks.count) // id duplicado quebra a List
    }

    @Test("recurso ausente vira erro tipado, não crash")
    func recursoAusente() async {
        let repository = Default_TalkRepository(service: TalkService(resource: "nao-existe"))

        await #expect(throws: TalkServiceError.self) {
            try await repository.talks()
        }
    }
}
