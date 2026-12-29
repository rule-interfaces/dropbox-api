import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashFirstLaunchedWebStartPage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashFirstLaunchedWebStartPage.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashFirstLaunchedWebStartPage
        }

        private init(tag: Dropbox.TeamLogEventTypeDashFirstLaunchedWebStartPage.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashFirstLaunchedWebStartPage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashFirstLaunchedWebStartPage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashFirstLaunchedWebStartPage = "dash_first_launched_web_start_page"
    }
}
