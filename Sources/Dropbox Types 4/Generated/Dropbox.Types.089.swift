import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectPolicyDeactivated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectPolicyDeactivated.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectPolicyDeactivated
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectPolicyDeactivated.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectPolicyDeactivated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectPolicyDeactivated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectPolicyDeactivated = "protect_policy_deactivated"
    }
}
