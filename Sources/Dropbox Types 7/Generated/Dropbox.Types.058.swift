import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingGetFileMetadataIndividualResultAccessError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingGetFileMetadataIndividualResultAccessError.Tag
        public var accessError: Dropbox.SharingSharingFileAccessError

        public init(accessError: Dropbox.SharingSharingFileAccessError) {
            self.accessError = accessError
            self.tag = .accessError
        }

        private init(tag: Dropbox.SharingGetFileMetadataIndividualResultAccessError.Tag, accessError: Dropbox.SharingSharingFileAccessError) {
            self.tag = tag
            self.accessError = accessError
        }
    }
}

extension Dropbox.SharingGetFileMetadataIndividualResultAccessError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingGetFileMetadataIndividualResultAccessError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessError = "access_error"
    }
}
