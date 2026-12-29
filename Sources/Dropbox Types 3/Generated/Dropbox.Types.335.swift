import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgWebSessionsChangeFixedLengthPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgWebSessionsChangeFixedLengthPolicy.Tag

        public init() {
            self.tag = .webSessionsChangeFixedLengthPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgWebSessionsChangeFixedLengthPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgWebSessionsChangeFixedLengthPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgWebSessionsChangeFixedLengthPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSessionsChangeFixedLengthPolicy = "web_sessions_change_fixed_length_policy"
    }
}
