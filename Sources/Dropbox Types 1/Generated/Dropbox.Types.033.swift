import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionTypeSequential: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionTypeSequential.Tag

        public init() {
            self.tag = .sequential
        }

        private init(tag: Dropbox.FilesUploadSessionTypeSequential.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionTypeSequential.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionTypeSequential {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sequential
    }
}
