import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEncryptedFolderEnrollBackupKey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEncryptedFolderEnrollBackupKey.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .encryptedFolderEnrollBackupKey
        }

        private init(tag: Dropbox.TeamLogEventTypeEncryptedFolderEnrollBackupKey.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEncryptedFolderEnrollBackupKey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEncryptedFolderEnrollBackupKey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderEnrollBackupKey = "encrypted_folder_enroll_backup_key"
    }
}
