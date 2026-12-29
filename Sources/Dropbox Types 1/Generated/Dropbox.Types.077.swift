import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileActionCreateViewLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileActionCreateViewLink.Tag

        public init() {
            self.tag = .createViewLink
        }

        private init(tag: Dropbox.SharingFileActionCreateViewLink.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFileActionCreateViewLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileActionCreateViewLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createViewLink = "create_view_link"
    }
}
