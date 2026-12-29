import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEncryptedFolderEnrollBackupKey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollBackupKey.Tag

        public init() {
            self.tag = .encryptedFolderEnrollBackupKey
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollBackupKey.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollBackupKey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollBackupKey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderEnrollBackupKey = "encrypted_folder_enroll_backup_key"
    }
}
