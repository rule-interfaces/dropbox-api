import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeLogout: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeLogout.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .logout
        }

        private init(tag: Dropbox.TeamLogEventTypeLogout.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeLogout.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeLogout {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logout
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeBackupAdminInvitationSent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeBackupAdminInvitationSent.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .backupAdminInvitationSent
        }

        private init(tag: Dropbox.TeamLogEventTypeBackupAdminInvitationSent.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeBackupAdminInvitationSent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeBackupAdminInvitationSent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case backupAdminInvitationSent = "backup_admin_invitation_sent"
    }
}
