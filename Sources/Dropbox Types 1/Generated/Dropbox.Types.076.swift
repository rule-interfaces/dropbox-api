import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileActionCreateLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileActionCreateLink.Tag

        public init() {
            self.tag = .createLink
        }

        private init(tag: Dropbox.SharingFileActionCreateLink.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFileActionCreateLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileActionCreateLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createLink = "create_link"
    }
}
