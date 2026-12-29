import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeBackupInvitationOpened: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeBackupInvitationOpened.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .backupInvitationOpened
        }

        private init(tag: Dropbox.TeamLogEventTypeBackupInvitationOpened.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeBackupInvitationOpened.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeBackupInvitationOpened {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case backupInvitationOpened = "backup_invitation_opened"
    }
}
