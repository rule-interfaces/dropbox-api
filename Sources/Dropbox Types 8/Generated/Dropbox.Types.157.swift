import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesCreateFolderBatchResultEntrySuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesCreateFolderBatchResultEntrySuccess.Tag
        public var metadata: Dropbox.FilesFolderMetadata

        public init(metadata: Dropbox.FilesFolderMetadata) {
            self.metadata = metadata
            self.tag = .success
        }

        private init(tag: Dropbox.FilesCreateFolderBatchResultEntrySuccess.Tag, metadata: Dropbox.FilesFolderMetadata) {
            self.tag = tag
            self.metadata = metadata
        }
    }
}

extension Dropbox.FilesCreateFolderBatchResultEntrySuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesCreateFolderBatchResultEntrySuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
