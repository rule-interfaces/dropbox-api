import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailErrorEncryptedContent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailErrorEncryptedContent.Tag

        public init() {
            self.tag = .encryptedContent
        }

        private init(tag: Dropbox.FilesThumbnailErrorEncryptedContent.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailErrorEncryptedContent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailErrorEncryptedContent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedContent = "encrypted_content"
    }
}
