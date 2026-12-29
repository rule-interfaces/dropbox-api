import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAlphaResolvedVisibilityPublic: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAlphaResolvedVisibilityPublic.Tag

        public init() {
            self.tag = .`public`
        }

        private init(tag: Dropbox.SharingAlphaResolvedVisibilityPublic.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAlphaResolvedVisibilityPublic.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAlphaResolvedVisibilityPublic {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAlphaResolvedVisibilityTeamOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAlphaResolvedVisibilityTeamOnly.Tag

        public init() {
            self.tag = .teamOnly
        }

        private init(tag: Dropbox.SharingAlphaResolvedVisibilityTeamOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAlphaResolvedVisibilityTeamOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAlphaResolvedVisibilityTeamOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamOnly = "team_only"
    }
}
