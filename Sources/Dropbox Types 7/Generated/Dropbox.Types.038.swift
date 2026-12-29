import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileTaggingPathToTags: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var tags: [Dropbox.FileTaggingTag]

        public init(path: String, tags: [Dropbox.FileTaggingTag]) {
            self.path = path
            self.tags = tags
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesCreateFolderBatchJobStatusFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesCreateFolderBatchJobStatusFailed.Tag
        public var failed: Dropbox.FilesCreateFolderBatchError

        public init(failed: Dropbox.FilesCreateFolderBatchError) {
            self.failed = failed
            self.tag = .failed
        }

        private init(tag: Dropbox.FilesCreateFolderBatchJobStatusFailed.Tag, failed: Dropbox.FilesCreateFolderBatchError) {
            self.tag = tag
            self.failed = failed
        }
    }
}

extension Dropbox.FilesCreateFolderBatchJobStatusFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesCreateFolderBatchJobStatusFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}
