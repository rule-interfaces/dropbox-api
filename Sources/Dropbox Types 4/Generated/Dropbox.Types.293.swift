import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeWebSessionsChangeActiveSessionLimit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeWebSessionsChangeActiveSessionLimit.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .webSessionsChangeActiveSessionLimit
        }

        private init(tag: Dropbox.TeamLogEventTypeWebSessionsChangeActiveSessionLimit.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeWebSessionsChangeActiveSessionLimit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeWebSessionsChangeActiveSessionLimit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSessionsChangeActiveSessionLimit = "web_sessions_change_active_session_limit"
    }
}
