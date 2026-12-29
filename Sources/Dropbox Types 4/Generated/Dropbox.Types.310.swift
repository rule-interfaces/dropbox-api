import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTfaChangeBackupPhone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTfaChangeBackupPhone.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .tfaChangeBackupPhone
        }

        private init(tag: Dropbox.TeamLogEventTypeTfaChangeBackupPhone.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTfaChangeBackupPhone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTfaChangeBackupPhone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaChangeBackupPhone = "tfa_change_backup_phone"
    }
}
