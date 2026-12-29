import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAlphaResolvedVisibilityOnlyYou: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAlphaResolvedVisibilityOnlyYou.Tag

        public init() {
            self.tag = .onlyYou
        }

        private init(tag: Dropbox.SharingAlphaResolvedVisibilityOnlyYou.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAlphaResolvedVisibilityOnlyYou.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAlphaResolvedVisibilityOnlyYou {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onlyYou = "only_you"
    }
}
