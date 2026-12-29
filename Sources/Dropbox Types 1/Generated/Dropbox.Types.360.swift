import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionAppendBatchEntryErrorIncorrectOffset: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionAppendBatchEntryErrorIncorrectOffset.Tag
        public var correctOffset: UInt64

        public init(correctOffset: UInt64) {
            self.correctOffset = correctOffset
            self.tag = .incorrectOffset
        }

        private init(tag: Dropbox.FilesUploadSessionAppendBatchEntryErrorIncorrectOffset.Tag, correctOffset: UInt64) {
            self.tag = tag
            self.correctOffset = correctOffset
        }
    }
}

extension Dropbox.FilesUploadSessionAppendBatchEntryErrorIncorrectOffset.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionAppendBatchEntryErrorIncorrectOffset {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incorrectOffset = "incorrect_offset"
    }
}
