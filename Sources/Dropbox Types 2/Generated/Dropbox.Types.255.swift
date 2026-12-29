import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgInviteAcceptanceEmailPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgInviteAcceptanceEmailPolicyChanged.Tag

        public init() {
            self.tag = .inviteAcceptanceEmailPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgInviteAcceptanceEmailPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgInviteAcceptanceEmailPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgInviteAcceptanceEmailPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inviteAcceptanceEmailPolicyChanged = "invite_acceptance_email_policy_changed"
    }
}
