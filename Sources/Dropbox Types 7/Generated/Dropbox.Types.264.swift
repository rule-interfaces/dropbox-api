import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberSendInvitePolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberSendInvitePolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogMemberSendInvitePolicy
        public var previousValue: Dropbox.TeamLogMemberSendInvitePolicy

        public init(newValue: Dropbox.TeamLogMemberSendInvitePolicy, previousValue: Dropbox.TeamLogMemberSendInvitePolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .memberSendInvitePolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberSendInvitePolicyChangedDetails.Tag, newValue: Dropbox.TeamLogMemberSendInvitePolicy, previousValue: Dropbox.TeamLogMemberSendInvitePolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberSendInvitePolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberSendInvitePolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSendInvitePolicyChangedDetails = "member_send_invite_policy_changed_details"
    }
}
