import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailSizeW64h64: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailSizeW64h64.Tag

        public init() {
            self.tag = .w64h64
        }

        private init(tag: Dropbox.FilesThumbnailSizeW64h64.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailSizeW64h64.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailSizeW64h64 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case w64h64
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailSizeW128h128: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailSizeW128h128.Tag

        public init() {
            self.tag = .w128h128
        }

        private init(tag: Dropbox.FilesThumbnailSizeW128h128.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailSizeW128h128.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailSizeW128h128 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case w128h128
    }
}
