import Foundation
import Testing
@testable import Jang

@MainActor
@Suite("TalkListViewModel")
struct TalkListViewModelTests {

    @Test("sucesso publica as talks que o UseCase devolveu")
    func carregaComSucesso() async {
        let talk = Talk.mock(id: "T-01")
        let viewModel = TalkListViewModel(useCase: TalkListUseCaseMock(result: .success([talk])))

        #expect(viewModel.source.state == .idle)

        await viewModel.load()

        #expect(viewModel.source.state == .success([talk]))
    }

    @Test("falha do UseCase vira .failure, não crash")
    func carregaComFalha() async {
        let viewModel = TalkListViewModel(useCase: TalkListUseCaseMock(result: .failure(MockError())))

        await viewModel.load()

        #expect(viewModel.source.state == .failure)
    }

    @Test("selecionar talk publica a rota de detalhe")
    func publicaRota() {
        let talk = Talk.mock(id: "T-01")
        let viewModel = TalkListViewModel(useCase: TalkListUseCaseMock())

        viewModel.select(talk)

        #expect(viewModel.source.route == .detail(talk))
    }
}
