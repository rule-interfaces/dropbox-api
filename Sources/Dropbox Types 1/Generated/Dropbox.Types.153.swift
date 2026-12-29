import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailModeOriginal: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailModeOriginal.Tag

        public init() {
            self.tag = .original
        }

        private init(tag: Dropbox.FilesThumbnailModeOriginal.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailModeOriginal.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailModeOriginal {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case original
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailSizeW32h32: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailSizeW32h32.Tag

        public init() {
            self.tag = .w32h32
        }

        private init(tag: Dropbox.FilesThumbnailSizeW32h32.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailSizeW32h32.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailSizeW32h32 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case w32h32
    }
}
