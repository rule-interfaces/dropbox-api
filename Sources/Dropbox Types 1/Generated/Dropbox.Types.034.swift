import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionTypeConcurrent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionTypeConcurrent.Tag

        public init() {
            self.tag = .concurrent
        }

        private init(tag: Dropbox.FilesUploadSessionTypeConcurrent.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionTypeConcurrent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionTypeConcurrent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case concurrent
    }
}
