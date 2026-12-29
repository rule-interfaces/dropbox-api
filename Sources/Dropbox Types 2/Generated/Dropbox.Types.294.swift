import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEncryptedFolderEnrollBackupKeyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEncryptedFolderEnrollBackupKeyDetails.Tag
        public var backupKeyId: String

        public init(backupKeyId: String) {
            self.backupKeyId = backupKeyId
            self.tag = .encryptedFolderEnrollBackupKeyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEncryptedFolderEnrollBackupKeyDetails.Tag, backupKeyId: String) {
            self.tag = tag
            self.backupKeyId = backupKeyId
        }
    }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderEnrollBackupKeyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderEnrollBackupKeyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderEnrollBackupKeyDetails = "encrypted_folder_enroll_backup_key_details"
    }
}
