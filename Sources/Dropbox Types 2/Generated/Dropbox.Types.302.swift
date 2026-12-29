import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEncryptedFolderUnenrollClientDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEncryptedFolderUnenrollClientDetails.Tag
        public var clientKeyId: String

        public init(clientKeyId: String) {
            self.clientKeyId = clientKeyId
            self.tag = .encryptedFolderUnenrollClientDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEncryptedFolderUnenrollClientDetails.Tag, clientKeyId: String) {
            self.tag = tag
            self.clientKeyId = clientKeyId
        }
    }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderUnenrollClientDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderUnenrollClientDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderUnenrollClientDetails = "encrypted_folder_unenroll_client_details"
    }
}
