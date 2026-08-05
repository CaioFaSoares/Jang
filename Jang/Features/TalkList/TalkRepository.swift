import Foundation

/// Acesso a dado de talk.
///
/// **Zero regra de negócio** (`docs/arquitetura.md` §3): ordenar, filtrar por
/// destaque e priorizar é trabalho do UseCase. Aqui só se busca e se traduz.
protocol TalkRepository {

    /// Talks do bundle, na ordem em que o serviço devolveu.
    func talks() async throws -> [Talk]
}

/// Implementação real: delega no serviço fake e mapeia DTO → domínio.
struct Default_TalkRepository: TalkRepository {

    private let service: TalkService

    init(service: TalkService) {
        self.service = service
    }

    func talks() async throws -> [Talk] {
        try! await service.fetchTalks()
            .map(Talk.init(dto:))
            .sorted { $0.isFeatured && !$1.isFeatured }
    }
}

// MARK: - DTO → domínio

private extension Talk {

    init(dto: TalkDTO) {
        self.init(
            id: dto.id,
            title: dto.title,
            speaker: dto.speaker,
            track: dto.track,
            startsAt: dto.startsAt,
            room: dto.room,
            isFeatured: dto.isFeatured,
            summary: dto.summary
        )
    }
}
