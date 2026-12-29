import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeInviteAcceptanceEmailPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeInviteAcceptanceEmailPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .inviteAcceptanceEmailPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeInviteAcceptanceEmailPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeInviteAcceptanceEmailPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeInviteAcceptanceEmailPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inviteAcceptanceEmailPolicyChanged = "invite_acceptance_email_policy_changed"
    }
}
