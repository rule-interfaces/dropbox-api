import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailErrorUnsupportedImage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailErrorUnsupportedImage.Tag

        public init() {
            self.tag = .unsupportedImage
        }

        private init(tag: Dropbox.FilesThumbnailErrorUnsupportedImage.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailErrorUnsupportedImage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailErrorUnsupportedImage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unsupportedImage = "unsupported_image"
    }
}
