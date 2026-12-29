import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashFirstLaunchedDesktop: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashFirstLaunchedDesktop.Tag

        public init() {
            self.tag = .dashFirstLaunchedDesktop
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashFirstLaunchedDesktop.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashFirstLaunchedDesktop.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashFirstLaunchedDesktop {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashFirstLaunchedDesktop = "dash_first_launched_desktop"
    }
}
