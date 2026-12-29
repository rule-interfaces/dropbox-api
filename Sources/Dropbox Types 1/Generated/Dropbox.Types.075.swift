import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileActionShareLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileActionShareLink.Tag

        public init() {
            self.tag = .shareLink
        }

        private init(tag: Dropbox.SharingFileActionShareLink.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFileActionShareLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileActionShareLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shareLink = "share_link"
    }
}
