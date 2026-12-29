import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAccessLevelTraverse: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAccessLevelTraverse.Tag

        public init() {
            self.tag = .traverse
        }

        private init(tag: Dropbox.SharingAccessLevelTraverse.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAccessLevelTraverse.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAccessLevelTraverse {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case traverse
    }
}
