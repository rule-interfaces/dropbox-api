import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishErrorPath: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionFinishErrorPath.Tag
        public var path: Dropbox.FilesWriteError

        public init(path: Dropbox.FilesWriteError) {
            self.path = path
            self.tag = .path
        }

        private init(tag: Dropbox.FilesUploadSessionFinishErrorPath.Tag, path: Dropbox.FilesWriteError) {
            self.tag = tag
            self.path = path
        }
    }
}

extension Dropbox.FilesUploadSessionFinishErrorPath.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionFinishErrorPath {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case path
    }
}
