import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesLookupErrorNotFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesLookupErrorNotFolder.Tag

        public init() {
            self.tag = .notFolder
        }

        private init(tag: Dropbox.FilePropertiesLookupErrorNotFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilePropertiesLookupErrorNotFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesLookupErrorNotFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notFolder = "not_folder"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesLookupErrorRestrictedContent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesLookupErrorRestrictedContent.Tag

        public init() {
            self.tag = .restrictedContent
        }

        private init(tag: Dropbox.FilePropertiesLookupErrorRestrictedContent.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilePropertiesLookupErrorRestrictedContent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesLookupErrorRestrictedContent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case restrictedContent = "restricted_content"
    }
}
