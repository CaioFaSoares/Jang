import Foundation
@testable import Jang

/// Mocks vivem **no target de teste**, nunca no de produção (`docs/arquitetura.md` §1).

/// Repository de teste: devolve o que você mandou — dado ou erro.
struct TalkRepositoryMock: TalkRepository {

    var result: Result<[Talk], Error> = .success([])

    func talks() async throws -> [Talk] {
        try result.get()
    }
}

/// UseCase de teste: mesma ideia, um degrau acima.
struct TalkListUseCaseMock: TalkListUseCase {

    var result: Result<[Talk], Error> = .success([])

    func talks() async throws -> [Talk] {
        try result.get()
    }
}

/// Erro genérico para caminho de falha.
struct MockError: Error {}

extension Talk {

    /// Talk de teste. Só o que o teste variar precisa ser passado.
    static func mock(
        id: String = "T-00",
        startsAt: Date = Date(timeIntervalSince1970: 0),
        isFeatured: Bool = false
    ) -> Talk {
        Talk(
            id: id,
            title: "Título \(id)",
            speaker: "Palestrante \(id)",
            track: "Arquitetura",
            startsAt: startsAt,
            room: "Sala 1",
            isFeatured: isFeatured,
            summary: "Resumo \(id)."
        )
    }
}
