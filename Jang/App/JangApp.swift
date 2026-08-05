import SwiftUI

@main
struct JangApp: App {

    var body: some Scene {
        WindowGroup {
            // Composição das dependências acontece aqui: cada camada recebe a de
            // baixo por `init`, ninguém instancia a própria (`docs/arquitetura.md` §3).
            TalkListView(
                viewModel: TalkListViewModel(
                    useCase: Default_TalkListUseCase(
                        repository: Default_TalkRepository(service: TalkService())
                    )
                )
            )
        }
    }
}
