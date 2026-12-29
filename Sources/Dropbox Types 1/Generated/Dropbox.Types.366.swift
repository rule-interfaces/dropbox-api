import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishErrorTooManyWriteOperations: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionFinishErrorTooManyWriteOperations.Tag

        public init() {
            self.tag = .tooManyWriteOperations
        }

        private init(tag: Dropbox.FilesUploadSessionFinishErrorTooManyWriteOperations.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionFinishErrorTooManyWriteOperations.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionFinishErrorTooManyWriteOperations {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooManyWriteOperations = "too_many_write_operations"
    }
}
