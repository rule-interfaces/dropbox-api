import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectPolicyDeactivated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectPolicyDeactivated.Tag

        public init() {
            self.tag = .protectPolicyDeactivated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectPolicyDeactivated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectPolicyDeactivated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectPolicyDeactivated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectPolicyDeactivated = "protect_policy_deactivated"
    }
}
