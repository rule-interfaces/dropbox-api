import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesMediaInfoMetadata: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesMediaInfoMetadata.Tag
        public var metadata: Dropbox.FilesMediaMetadata

        public init(metadata: Dropbox.FilesMediaMetadata) {
            self.metadata = metadata
            self.tag = .metadata
        }

        private init(tag: Dropbox.FilesMediaInfoMetadata.Tag, metadata: Dropbox.FilesMediaMetadata) {
            self.tag = tag
            self.metadata = metadata
        }
    }
}

extension Dropbox.FilesMediaInfoMetadata.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesMediaInfoMetadata {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metadata
    }
}
