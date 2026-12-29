import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEncryptedFolderRemoveBackupKeyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEncryptedFolderRemoveBackupKeyDetails.Tag
        public var backupKeyId: String

        public init(backupKeyId: String) {
            self.backupKeyId = backupKeyId
            self.tag = .encryptedFolderRemoveBackupKeyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEncryptedFolderRemoveBackupKeyDetails.Tag, backupKeyId: String) {
            self.tag = tag
            self.backupKeyId = backupKeyId
        }
    }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderRemoveBackupKeyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderRemoveBackupKeyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderRemoveBackupKeyDetails = "encrypted_folder_remove_backup_key_details"
    }
}
