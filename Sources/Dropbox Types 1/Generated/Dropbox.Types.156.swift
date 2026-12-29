import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailSizeW640h480: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailSizeW640h480.Tag

        public init() {
            self.tag = .w640h480
        }

        private init(tag: Dropbox.FilesThumbnailSizeW640h480.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailSizeW640h480.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailSizeW640h480 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case w640h480
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailSizeW960h640: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailSizeW960h640.Tag

        public init() {
            self.tag = .w960h640
        }

        private init(tag: Dropbox.FilesThumbnailSizeW960h640.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailSizeW960h640.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailSizeW960h640 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case w960h640
    }
}
