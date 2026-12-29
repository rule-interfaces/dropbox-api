import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishErrorEncryptionNotSupported: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionFinishErrorEncryptionNotSupported.Tag

        public init() {
            self.tag = .encryptionNotSupported
        }

        private init(tag: Dropbox.FilesUploadSessionFinishErrorEncryptionNotSupported.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionFinishErrorEncryptionNotSupported.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionFinishErrorEncryptionNotSupported {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptionNotSupported = "encryption_not_supported"
    }
}
