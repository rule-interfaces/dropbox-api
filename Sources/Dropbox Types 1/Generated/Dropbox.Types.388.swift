import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingResolvedVisibilityNoOne: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingResolvedVisibilityNoOne.Tag

        public init() {
            self.tag = .noOne
        }

        private init(tag: Dropbox.SharingResolvedVisibilityNoOne.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingResolvedVisibilityNoOne.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingResolvedVisibilityNoOne {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noOne = "no_one"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingResolvedVisibilityOnlyYou: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingResolvedVisibilityOnlyYou.Tag

        public init() {
            self.tag = .onlyYou
        }

        private init(tag: Dropbox.SharingResolvedVisibilityOnlyYou.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingResolvedVisibilityOnlyYou.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingResolvedVisibilityOnlyYou {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onlyYou = "only_you"
    }
}
