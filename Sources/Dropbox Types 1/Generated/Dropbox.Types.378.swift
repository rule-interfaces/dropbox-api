import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailErrorUnsupportedExtension: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailErrorUnsupportedExtension.Tag

        public init() {
            self.tag = .unsupportedExtension
        }

        private init(tag: Dropbox.FilesThumbnailErrorUnsupportedExtension.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailErrorUnsupportedExtension.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailErrorUnsupportedExtension {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unsupportedExtension = "unsupported_extension"
    }
}
