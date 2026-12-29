import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailErrorConversionError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailErrorConversionError.Tag

        public init() {
            self.tag = .conversionError
        }

        private init(tag: Dropbox.FilesThumbnailErrorConversionError.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailErrorConversionError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailErrorConversionError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversionError = "conversion_error"
    }
}
