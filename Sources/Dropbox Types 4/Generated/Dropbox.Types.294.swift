import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeWebSessionsChangeFixedLengthPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeWebSessionsChangeFixedLengthPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .webSessionsChangeFixedLengthPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeWebSessionsChangeFixedLengthPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeWebSessionsChangeFixedLengthPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeWebSessionsChangeFixedLengthPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSessionsChangeFixedLengthPolicy = "web_sessions_change_fixed_length_policy"
    }
}
