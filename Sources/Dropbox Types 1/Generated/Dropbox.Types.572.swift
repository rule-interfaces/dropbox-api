import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionLookupErrorTooLarge: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionLookupErrorTooLarge.Tag

        public init() {
            self.tag = .tooLarge
        }

        private init(tag: Dropbox.FilesUploadSessionLookupErrorTooLarge.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionLookupErrorTooLarge.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionLookupErrorTooLarge {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooLarge = "too_large"
    }
}
