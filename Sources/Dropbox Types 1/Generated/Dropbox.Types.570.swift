import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionLookupErrorIncorrectOffset: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionLookupErrorIncorrectOffset.Tag
        public var correctOffset: UInt64

        public init(correctOffset: UInt64) {
            self.correctOffset = correctOffset
            self.tag = .incorrectOffset
        }

        private init(tag: Dropbox.FilesUploadSessionLookupErrorIncorrectOffset.Tag, correctOffset: UInt64) {
            self.tag = tag
            self.correctOffset = correctOffset
        }
    }
}

extension Dropbox.FilesUploadSessionLookupErrorIncorrectOffset.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionLookupErrorIncorrectOffset {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incorrectOffset = "incorrect_offset"
    }
}
