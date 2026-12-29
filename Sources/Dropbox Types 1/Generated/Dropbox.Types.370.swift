import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishErrorPayloadTooLarge: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionFinishErrorPayloadTooLarge.Tag

        public init() {
            self.tag = .payloadTooLarge
        }

        private init(tag: Dropbox.FilesUploadSessionFinishErrorPayloadTooLarge.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionFinishErrorPayloadTooLarge.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionFinishErrorPayloadTooLarge {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case payloadTooLarge = "payload_too_large"
    }
}
