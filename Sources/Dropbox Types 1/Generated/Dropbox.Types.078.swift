import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileActionCreateEditLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileActionCreateEditLink.Tag

        public init() {
            self.tag = .createEditLink
        }

        private init(tag: Dropbox.SharingFileActionCreateEditLink.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFileActionCreateEditLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileActionCreateEditLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createEditLink = "create_edit_link"
    }
}
