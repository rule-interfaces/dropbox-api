import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailFormatJpeg: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailFormatJpeg.Tag

        public init() {
            self.tag = .jpeg
        }

        private init(tag: Dropbox.FilesThumbnailFormatJpeg.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailFormatJpeg.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailFormatJpeg {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jpeg
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailFormatPng: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailFormatPng.Tag

        public init() {
            self.tag = .png
        }

        private init(tag: Dropbox.FilesThumbnailFormatPng.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailFormatPng.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailFormatPng {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case png
    }
}
