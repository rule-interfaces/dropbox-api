import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesMetadataV2Metadata: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesMetadataV2Metadata.Tag
        public var metadata: Dropbox.FilesMetadata

        public init(metadata: Dropbox.FilesMetadata) {
            self.metadata = metadata
            self.tag = .metadata
        }

        private init(tag: Dropbox.FilesMetadataV2Metadata.Tag, metadata: Dropbox.FilesMetadata) {
            self.tag = tag
            self.metadata = metadata
        }
    }
}

extension Dropbox.FilesMetadataV2Metadata.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesMetadataV2Metadata {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metadata
    }
}
