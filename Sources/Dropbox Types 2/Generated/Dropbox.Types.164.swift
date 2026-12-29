import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgBackupAdminInvitationSent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgBackupAdminInvitationSent.Tag

        public init() {
            self.tag = .backupAdminInvitationSent
        }

        private init(tag: Dropbox.TeamLogEventTypeArgBackupAdminInvitationSent.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgBackupAdminInvitationSent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgBackupAdminInvitationSent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case backupAdminInvitationSent = "backup_admin_invitation_sent"
    }
}
