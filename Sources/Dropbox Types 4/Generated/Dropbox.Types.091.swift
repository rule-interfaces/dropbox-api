import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectPolicyUpdated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectPolicyUpdated.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectPolicyUpdated
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectPolicyUpdated.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectPolicyUpdated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectPolicyUpdated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectPolicyUpdated = "protect_policy_updated"
    }
}
