import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionLookupErrorClosed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionLookupErrorClosed.Tag

        public init() {
            self.tag = .closed
        }

        private init(tag: Dropbox.FilesUploadSessionLookupErrorClosed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionLookupErrorClosed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionLookupErrorClosed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case closed
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionLookupErrorNotClosed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionLookupErrorNotClosed.Tag

        public init() {
            self.tag = .notClosed
        }

        private init(tag: Dropbox.FilesUploadSessionLookupErrorNotClosed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionLookupErrorNotClosed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionLookupErrorNotClosed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notClosed = "not_closed"
    }
}
