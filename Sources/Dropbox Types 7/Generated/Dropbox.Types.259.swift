import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsInviteAcceptanceEmailPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsInviteAcceptanceEmailPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogInviteAcceptanceEmailPolicy
        public var previousValue: Dropbox.TeamLogInviteAcceptanceEmailPolicy

        public init(newValue: Dropbox.TeamLogInviteAcceptanceEmailPolicy, previousValue: Dropbox.TeamLogInviteAcceptanceEmailPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .inviteAcceptanceEmailPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsInviteAcceptanceEmailPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogInviteAcceptanceEmailPolicy,
            previousValue: Dropbox.TeamLogInviteAcceptanceEmailPolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsInviteAcceptanceEmailPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsInviteAcceptanceEmailPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inviteAcceptanceEmailPolicyChangedDetails = "invite_acceptance_email_policy_changed_details"
    }
}
