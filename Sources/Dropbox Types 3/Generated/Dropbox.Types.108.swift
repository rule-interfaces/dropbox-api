import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectPolicyUpdated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectPolicyUpdated.Tag

        public init() {
            self.tag = .protectPolicyUpdated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectPolicyUpdated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectPolicyUpdated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectPolicyUpdated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectPolicyUpdated = "protect_policy_updated"
    }
}
