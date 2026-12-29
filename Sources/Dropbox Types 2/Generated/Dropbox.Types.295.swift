import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEncryptedFolderEnrollClientDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEncryptedFolderEnrollClientDetails.Tag
        public var clientKeyId: String

        public init(clientKeyId: String) {
            self.clientKeyId = clientKeyId
            self.tag = .encryptedFolderEnrollClientDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEncryptedFolderEnrollClientDetails.Tag, clientKeyId: String) {
            self.tag = tag
            self.clientKeyId = clientKeyId
        }
    }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderEnrollClientDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderEnrollClientDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderEnrollClientDetails = "encrypted_folder_enroll_client_details"
    }
}
