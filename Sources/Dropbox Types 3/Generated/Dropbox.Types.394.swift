import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashFirstLaunchedDesktop: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashFirstLaunchedDesktop.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashFirstLaunchedDesktop
        }

        private init(tag: Dropbox.TeamLogEventTypeDashFirstLaunchedDesktop.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashFirstLaunchedDesktop.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashFirstLaunchedDesktop {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashFirstLaunchedDesktop = "dash_first_launched_desktop"
    }
}
