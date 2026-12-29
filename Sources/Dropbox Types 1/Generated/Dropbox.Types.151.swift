import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailFormatWebp: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailFormatWebp.Tag

        public init() {
            self.tag = .webp
        }

        private init(tag: Dropbox.FilesThumbnailFormatWebp.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailFormatWebp.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailFormatWebp {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webp
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailModeStrict: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailModeStrict.Tag

        public init() {
            self.tag = .strict
        }

        private init(tag: Dropbox.FilesThumbnailModeStrict.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailModeStrict.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailModeStrict {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strict
    }
}
