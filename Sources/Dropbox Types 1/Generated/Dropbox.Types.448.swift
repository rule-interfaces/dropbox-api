import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingUnshareFolderErrorTooManyFiles: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingUnshareFolderErrorTooManyFiles.Tag

        public init() {
            self.tag = .tooManyFiles
        }

        private init(tag: Dropbox.SharingUnshareFolderErrorTooManyFiles.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingUnshareFolderErrorTooManyFiles.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingUnshareFolderErrorTooManyFiles {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooManyFiles = "too_many_files"
    }
}
