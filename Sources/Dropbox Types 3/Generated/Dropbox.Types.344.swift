import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPasskeyRemove: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPasskeyRemove.Tag

        public init() {
            self.tag = .passkeyRemove
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPasskeyRemove.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPasskeyRemove.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPasskeyRemove {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passkeyRemove = "passkey_remove"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTfaAddBackupPhone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTfaAddBackupPhone.Tag

        public init() {
            self.tag = .tfaAddBackupPhone
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTfaAddBackupPhone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTfaAddBackupPhone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTfaAddBackupPhone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaAddBackupPhone = "tfa_add_backup_phone"
    }
}
