import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTfaChangeStatus: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTfaChangeStatus.Tag

        public init() {
            self.tag = .tfaChangeStatus
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTfaChangeStatus.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTfaChangeStatus.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTfaChangeStatus {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaChangeStatus = "tfa_change_status"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTfaRemoveBackupPhone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTfaRemoveBackupPhone.Tag

        public init() {
            self.tag = .tfaRemoveBackupPhone
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTfaRemoveBackupPhone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTfaRemoveBackupPhone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTfaRemoveBackupPhone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaRemoveBackupPhone = "tfa_remove_backup_phone"
    }
}
