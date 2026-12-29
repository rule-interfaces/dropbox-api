import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesPathOrLinkLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesPathOrLinkLink.Tag
        public var url: String
        public var password: String?
        public var path: String?

        public init(url: String, password: String? = nil, path: String? = nil) {
            self.url = url
            self.password = password
            self.path = path
            self.tag = .link
        }

        private init(tag: Dropbox.FilesPathOrLinkLink.Tag, url: String, password: String?, path: String?) {
            self.tag = tag
            self.url = url
            self.password = password
            self.path = path
        }
    }
}

extension Dropbox.FilesPathOrLinkLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesPathOrLinkLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case link
    }
}
