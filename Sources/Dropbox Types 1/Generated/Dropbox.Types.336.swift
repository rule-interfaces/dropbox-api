import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsBackupAdminInvitationSentDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsBackupAdminInvitationSentDetails.Tag

        public init() {
            self.tag = .backupAdminInvitationSentDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsBackupAdminInvitationSentDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsBackupAdminInvitationSentDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsBackupAdminInvitationSentDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case backupAdminInvitationSentDetails = "backup_admin_invitation_sent_details"
    }
}
