import SwiftUI

/// Estado e ações da lista de talks.
///
/// Não chama serviço nem Repository: chama UseCase (`docs/arquitetura.md` §3).
@MainActor
@Observable
final class TalkListViewModel {

    /// Estado da tela. **Enum**, nunca coleção de `Bool` solto.
    enum State: Equatable {
        case idle
        case loading
        case success([Talk])
        case failure
    }

    /// Única fonte de estado mutável da tela.
    struct Source: Equatable {
        var state: State = .idle
        var isLoading = false
        var route: TalkListRoute?
    }

    private(set) var source = Source()

    private let useCase: TalkListUseCase

    init(useCase: TalkListUseCase) {
        self.useCase = useCase
    }

    /// Rota corrente, para a View apresentar e fechar o destino.
    ///
    /// A escrita volta pro `Source`, que segue sendo a única fonte mutável.
    var route: Binding<TalkListRoute?> {
        Binding(get: { self.source.route }, set: { self.source.route = $0 })
    }

    /// Carrega a lista. Chamada duplicada é ignorada enquanto há carga em voo.
    func load() async {
        guard source.state != .loading else { return }

        source.isLoading = true
        source.state = .loading

        do {
            source.state = .success(try await useCase.talks())
            source.isLoading = false
        } catch is CancellationError {
            source.state = .idle // cancelar não é errar: a tela volta ao ponto neutro
        } catch {
            source.state = .failure
            source.isLoading = false
        }
    }

    func select(_ talk: Talk) {
        source.route = .detail(talk)
    }
}
