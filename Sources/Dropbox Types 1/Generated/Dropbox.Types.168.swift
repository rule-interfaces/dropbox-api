import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchOrderByLastModifiedTime: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSearchOrderByLastModifiedTime.Tag

        public init() {
            self.tag = .lastModifiedTime
        }

        private init(tag: Dropbox.FilesSearchOrderByLastModifiedTime.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSearchOrderByLastModifiedTime.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSearchOrderByLastModifiedTime {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lastModifiedTime = "last_modified_time"
    }
}
