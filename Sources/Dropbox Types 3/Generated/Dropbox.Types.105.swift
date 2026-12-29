import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectPolicyActivated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectPolicyActivated.Tag

        public init() {
            self.tag = .protectPolicyActivated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectPolicyActivated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectPolicyActivated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectPolicyActivated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectPolicyActivated = "protect_policy_activated"
    }
}
