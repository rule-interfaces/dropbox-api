import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailSizeW1024h768: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailSizeW1024h768.Tag

        public init() {
            self.tag = .w1024h768
        }

        private init(tag: Dropbox.FilesThumbnailSizeW1024h768.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailSizeW1024h768.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailSizeW1024h768 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case w1024h768
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailSizeW2048h1536: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailSizeW2048h1536.Tag

        public init() {
            self.tag = .w2048h1536
        }

        private init(tag: Dropbox.FilesThumbnailSizeW2048h1536.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailSizeW2048h1536.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailSizeW2048h1536 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case w2048h1536
    }
}
