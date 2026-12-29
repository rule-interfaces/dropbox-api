import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgBackupInvitationOpened: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgBackupInvitationOpened.Tag

        public init() {
            self.tag = .backupInvitationOpened
        }

        private init(tag: Dropbox.TeamLogEventTypeArgBackupInvitationOpened.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgBackupInvitationOpened.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgBackupInvitationOpened {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case backupInvitationOpened = "backup_invitation_opened"
    }
}
