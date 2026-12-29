import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgWebSessionsChangeActiveSessionLimit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgWebSessionsChangeActiveSessionLimit.Tag

        public init() {
            self.tag = .webSessionsChangeActiveSessionLimit
        }

        private init(tag: Dropbox.TeamLogEventTypeArgWebSessionsChangeActiveSessionLimit.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgWebSessionsChangeActiveSessionLimit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgWebSessionsChangeActiveSessionLimit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSessionsChangeActiveSessionLimit = "web_sessions_change_active_session_limit"
    }
}
