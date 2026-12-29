import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsBackupInvitationOpenedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsBackupInvitationOpenedDetails.Tag

        public init() {
            self.tag = .backupInvitationOpenedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsBackupInvitationOpenedDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsBackupInvitationOpenedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsBackupInvitationOpenedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case backupInvitationOpenedDetails = "backup_invitation_opened_details"
    }
}
