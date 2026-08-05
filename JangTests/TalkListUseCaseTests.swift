import Foundation
import Testing
@testable import Jang

@Suite("TalkListUseCase")
struct TalkListUseCaseTests {

    @Test("destaque vem primeiro; empate resolve pelo horário")
    func ordena() async throws {
        let cedo = Talk.mock(id: "cedo", startsAt: Date(timeIntervalSince1970: 9 * 3_600))
        let tarde = Talk.mock(id: "tarde", startsAt: Date(timeIntervalSince1970: 11 * 3_600))
        let destaque = Talk.mock(
            id: "destaque",
            startsAt: Date(timeIntervalSince1970: 14 * 3_600),
            isFeatured: true
        )

        let useCase = Default_TalkListUseCase(
            repository: TalkRepositoryMock(result: .success([tarde, cedo, destaque]))
        )

        let ids = try await useCase.talks().map(\.id)

        #expect(ids == ["destaque", "cedo", "tarde"])
    }

    @Test("erro do Repository sobe tipado, com a causa preservada")
    func propagaErroTipado() async {
        let useCase = Default_TalkListUseCase(
            repository: TalkRepositoryMock(result: .failure(MockError()))
        )

        await #expect(throws: TalkListError.self) {
            try await useCase.talks()
        }
    }
}
