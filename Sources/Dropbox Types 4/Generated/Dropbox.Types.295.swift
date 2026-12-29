import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeWebSessionsChangeIdleLengthPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeWebSessionsChangeIdleLengthPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .webSessionsChangeIdleLengthPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeWebSessionsChangeIdleLengthPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeWebSessionsChangeIdleLengthPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeWebSessionsChangeIdleLengthPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSessionsChangeIdleLengthPolicy = "web_sessions_change_idle_length_policy"
    }
}
