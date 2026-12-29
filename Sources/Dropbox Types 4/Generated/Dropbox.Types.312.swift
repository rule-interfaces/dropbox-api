import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTfaRemoveBackupPhone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTfaRemoveBackupPhone.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .tfaRemoveBackupPhone
        }

        private init(tag: Dropbox.TeamLogEventTypeTfaRemoveBackupPhone.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTfaRemoveBackupPhone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTfaRemoveBackupPhone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaRemoveBackupPhone = "tfa_remove_backup_phone"
    }
}
