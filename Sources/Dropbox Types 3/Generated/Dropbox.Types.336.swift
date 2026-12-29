import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgWebSessionsChangeIdleLengthPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgWebSessionsChangeIdleLengthPolicy.Tag

        public init() {
            self.tag = .webSessionsChangeIdleLengthPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgWebSessionsChangeIdleLengthPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgWebSessionsChangeIdleLengthPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgWebSessionsChangeIdleLengthPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSessionsChangeIdleLengthPolicy = "web_sessions_change_idle_length_policy"
    }
}
