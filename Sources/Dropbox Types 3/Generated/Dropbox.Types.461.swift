import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEncryptedFolderEnrollClient: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEncryptedFolderEnrollClient.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .encryptedFolderEnrollClient
        }

        private init(tag: Dropbox.TeamLogEventTypeEncryptedFolderEnrollClient.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEncryptedFolderEnrollClient.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEncryptedFolderEnrollClient {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderEnrollClient = "encrypted_folder_enroll_client"
    }
}
