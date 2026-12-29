import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRequestedLinkAccessLevelDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRequestedLinkAccessLevelDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.SharingRequestedLinkAccessLevelDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRequestedLinkAccessLevelDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRequestedLinkAccessLevelDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}
