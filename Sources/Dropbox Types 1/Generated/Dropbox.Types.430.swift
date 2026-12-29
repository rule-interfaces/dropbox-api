import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLookupErrorUnsupportedContentType: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLookupErrorUnsupportedContentType.Tag

        public init() {
            self.tag = .unsupportedContentType
        }

        private init(tag: Dropbox.FilesLookupErrorUnsupportedContentType.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesLookupErrorUnsupportedContentType.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLookupErrorUnsupportedContentType {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unsupportedContentType = "unsupported_content_type"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLookupErrorLocked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLookupErrorLocked.Tag

        public init() {
            self.tag = .locked
        }

        private init(tag: Dropbox.FilesLookupErrorLocked.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesLookupErrorLocked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLookupErrorLocked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case locked
    }
}
