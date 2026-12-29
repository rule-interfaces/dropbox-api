import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEncryptedFolderUnenrollClient: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEncryptedFolderUnenrollClient.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .encryptedFolderUnenrollClient
        }

        private init(tag: Dropbox.TeamLogEventTypeEncryptedFolderUnenrollClient.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEncryptedFolderUnenrollClient.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEncryptedFolderUnenrollClient {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderUnenrollClient = "encrypted_folder_unenroll_client"
    }
}
