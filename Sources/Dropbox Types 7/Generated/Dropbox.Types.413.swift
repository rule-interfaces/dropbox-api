import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingUnshareFolderErrorAccessError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingUnshareFolderErrorAccessError.Tag
        public var accessError: Dropbox.SharingSharedFolderAccessError

        public init(accessError: Dropbox.SharingSharedFolderAccessError) {
            self.accessError = accessError
            self.tag = .accessError
        }

        private init(tag: Dropbox.SharingUnshareFolderErrorAccessError.Tag, accessError: Dropbox.SharingSharedFolderAccessError) {
            self.tag = tag
            self.accessError = accessError
        }
    }
}

extension Dropbox.SharingUnshareFolderErrorAccessError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingUnshareFolderErrorAccessError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessError = "access_error"
    }
}
