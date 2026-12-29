import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct FilesPathOrLinkPath: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesPathOrLinkPath.Tag
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
            self.tag = .path
        }

        private init(tag: Dropbox.FilesPathOrLinkPath.Tag, path: String?) {
            self.tag = tag
            self.path = path
        }
    }
}

extension Dropbox.FilesPathOrLinkPath.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesPathOrLinkPath {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case path
    }
}
