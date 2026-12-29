import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileActionUnshare: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileActionUnshare.Tag

        public init() {
            self.tag = .unshare
        }

        private init(tag: Dropbox.SharingFileActionUnshare.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFileActionUnshare.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileActionUnshare {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unshare
    }
}
