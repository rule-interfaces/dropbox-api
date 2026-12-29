import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingJobErrorUnshareFolderError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingJobErrorUnshareFolderError.Tag
        public var unshareFolderError: Dropbox.SharingUnshareFolderError

        public init(unshareFolderError: Dropbox.SharingUnshareFolderError) {
            self.unshareFolderError = unshareFolderError
            self.tag = .unshareFolderError
        }

        private init(tag: Dropbox.SharingJobErrorUnshareFolderError.Tag, unshareFolderError: Dropbox.SharingUnshareFolderError) {
            self.tag = tag
            self.unshareFolderError = unshareFolderError
        }
    }
}

extension Dropbox.SharingJobErrorUnshareFolderError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingJobErrorUnshareFolderError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unshareFolderError = "unshare_folder_error"
    }
}
