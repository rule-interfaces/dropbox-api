import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashFirstLaunchedWebStartPage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashFirstLaunchedWebStartPage.Tag

        public init() {
            self.tag = .dashFirstLaunchedWebStartPage
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashFirstLaunchedWebStartPage.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashFirstLaunchedWebStartPage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashFirstLaunchedWebStartPage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashFirstLaunchedWebStartPage = "dash_first_launched_web_start_page"
    }
}
