import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEncryptedFolderRemoveBackupKey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEncryptedFolderRemoveBackupKey.Tag

        public init() {
            self.tag = .encryptedFolderRemoveBackupKey
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEncryptedFolderRemoveBackupKey.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderRemoveBackupKey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderRemoveBackupKey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderRemoveBackupKey = "encrypted_folder_remove_backup_key"
    }
}
