import Foundation

/// Regra de negócio da lista de talks. Não conhece UI nem persistência.
protocol TalkListUseCase {

    /// Talks prontas para exibição: destaques primeiro, depois por horário.
    func talks() async throws -> [Talk]
}

/// Falhas da lista.
///
/// Guarda a causa: erro tipado **não engole** o original (`docs/arquitetura.md` §3).
enum TalkListError: Error {
    case unavailable(underlying: Error)
}

struct Default_TalkListUseCase: TalkListUseCase {

    private let repository: TalkRepository

    init(repository: TalkRepository) {
        self.repository = repository
    }

    func talks() async throws -> [Talk] {
        do {
            return try await repository.talks().sorted(by: Self.featuredThenByStart)
        } catch let cancellation as CancellationError {
            throw cancellation // cancelamento não é falha (`docs/arquitetura.md` §4)
        } catch {
            throw TalkListError.unavailable(underlying: error)
        }
    }

    /// Destaque vem antes; empate resolve pelo horário de início.
    private static func featuredThenByStart(_ lhs: Talk, _ rhs: Talk) -> Bool {
        lhs.isFeatured == rhs.isFeatured ? lhs.startsAt < rhs.startsAt : lhs.isFeatured
    }
}
