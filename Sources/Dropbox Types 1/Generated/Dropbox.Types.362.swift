import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionAppendBatchEntryErrorTooLarge: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionAppendBatchEntryErrorTooLarge.Tag

        public init() {
            self.tag = .tooLarge
        }

        private init(tag: Dropbox.FilesUploadSessionAppendBatchEntryErrorTooLarge.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionAppendBatchEntryErrorTooLarge.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionAppendBatchEntryErrorTooLarge {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooLarge = "too_large"
    }
}
