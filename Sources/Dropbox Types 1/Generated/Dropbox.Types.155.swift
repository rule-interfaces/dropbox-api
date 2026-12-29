import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailSizeW256h256: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailSizeW256h256.Tag

        public init() {
            self.tag = .w256h256
        }

        private init(tag: Dropbox.FilesThumbnailSizeW256h256.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailSizeW256h256.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailSizeW256h256 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case w256h256
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailSizeW480h320: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailSizeW480h320.Tag

        public init() {
            self.tag = .w480h320
        }

        private init(tag: Dropbox.FilesThumbnailSizeW480h320.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailSizeW480h320.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailSizeW480h320 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case w480h320
    }
}
