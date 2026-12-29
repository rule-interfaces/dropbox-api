import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchMatchTypeV2Metadata: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSearchMatchTypeV2Metadata.Tag

        public init() {
            self.tag = .metadata
        }

        private init(tag: Dropbox.FilesSearchMatchTypeV2Metadata.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSearchMatchTypeV2Metadata.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSearchMatchTypeV2Metadata {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metadata
    }
}
