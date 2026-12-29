import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectPolicyScheduled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectPolicyScheduled.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectPolicyScheduled
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectPolicyScheduled.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectPolicyScheduled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectPolicyScheduled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectPolicyScheduled = "protect_policy_scheduled"
    }
}
