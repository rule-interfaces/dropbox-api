import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEncryptedFolderEnrollClient: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollClient.Tag

        public init() {
            self.tag = .encryptedFolderEnrollClient
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollClient.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollClient.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollClient {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderEnrollClient = "encrypted_folder_enroll_client"
    }
}
