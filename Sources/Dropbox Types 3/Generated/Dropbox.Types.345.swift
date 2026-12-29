import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTfaAddSecurityKey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTfaAddSecurityKey.Tag

        public init() {
            self.tag = .tfaAddSecurityKey
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTfaAddSecurityKey.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTfaAddSecurityKey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTfaAddSecurityKey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaAddSecurityKey = "tfa_add_security_key"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTfaChangeBackupPhone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTfaChangeBackupPhone.Tag

        public init() {
            self.tag = .tfaChangeBackupPhone
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTfaChangeBackupPhone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTfaChangeBackupPhone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTfaChangeBackupPhone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaChangeBackupPhone = "tfa_change_backup_phone"
    }
}
