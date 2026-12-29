import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectPolicyScheduled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectPolicyScheduled.Tag

        public init() {
            self.tag = .protectPolicyScheduled
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectPolicyScheduled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectPolicyScheduled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectPolicyScheduled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectPolicyScheduled = "protect_policy_scheduled"
    }
}
