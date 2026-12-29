import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionLookupErrorPayloadTooLarge: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionLookupErrorPayloadTooLarge.Tag

        public init() {
            self.tag = .payloadTooLarge
        }

        private init(tag: Dropbox.FilesUploadSessionLookupErrorPayloadTooLarge.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionLookupErrorPayloadTooLarge.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionLookupErrorPayloadTooLarge {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case payloadTooLarge = "payload_too_large"
    }
}
