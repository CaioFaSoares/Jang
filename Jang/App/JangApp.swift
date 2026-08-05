import SwiftUI

@main
struct JangApp: App {

    var body: some Scene {
        WindowGroup {
            TalkListView(viewModel: TalkListViewModel())
        }
    }
}
