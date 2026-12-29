import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSaveUrlErrorInvalidUrl: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSaveUrlErrorInvalidUrl.Tag

        public init() {
            self.tag = .invalidUrl
        }

        private init(tag: Dropbox.FilesSaveUrlErrorInvalidUrl.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSaveUrlErrorInvalidUrl.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSaveUrlErrorInvalidUrl {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invalidUrl = "invalid_url"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSaveUrlErrorNotFound: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSaveUrlErrorNotFound.Tag

        public init() {
            self.tag = .notFound
        }

        private init(tag: Dropbox.FilesSaveUrlErrorNotFound.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSaveUrlErrorNotFound.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSaveUrlErrorNotFound {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notFound = "not_found"
    }
}
