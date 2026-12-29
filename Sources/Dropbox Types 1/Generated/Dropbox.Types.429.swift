import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLookupErrorNotFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLookupErrorNotFolder.Tag

        public init() {
            self.tag = .notFolder
        }

        private init(tag: Dropbox.FilesLookupErrorNotFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesLookupErrorNotFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLookupErrorNotFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notFolder = "not_folder"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLookupErrorRestrictedContent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLookupErrorRestrictedContent.Tag

        public init() {
            self.tag = .restrictedContent
        }

        private init(tag: Dropbox.FilesLookupErrorRestrictedContent.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesLookupErrorRestrictedContent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLookupErrorRestrictedContent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case restrictedContent = "restricted_content"
    }
}
