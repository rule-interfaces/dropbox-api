import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRequestedLinkAccessLevelMax: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRequestedLinkAccessLevelMax.Tag

        public init() {
            self.tag = .max
        }

        private init(tag: Dropbox.SharingRequestedLinkAccessLevelMax.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRequestedLinkAccessLevelMax.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRequestedLinkAccessLevelMax {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case max
    }
}
