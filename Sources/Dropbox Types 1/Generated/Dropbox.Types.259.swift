import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesCreateFolderBatchErrorTooManyFiles: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesCreateFolderBatchErrorTooManyFiles.Tag

        public init() {
            self.tag = .tooManyFiles
        }

        private init(tag: Dropbox.FilesCreateFolderBatchErrorTooManyFiles.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesCreateFolderBatchErrorTooManyFiles.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesCreateFolderBatchErrorTooManyFiles {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooManyFiles = "too_many_files"
    }
}
