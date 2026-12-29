import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingResolvedVisibilityPublic: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingResolvedVisibilityPublic.Tag

        public init() {
            self.tag = .`public`
        }

        private init(tag: Dropbox.SharingResolvedVisibilityPublic.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingResolvedVisibilityPublic.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingResolvedVisibilityPublic {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingResolvedVisibilityTeamOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingResolvedVisibilityTeamOnly.Tag

        public init() {
            self.tag = .teamOnly
        }

        private init(tag: Dropbox.SharingResolvedVisibilityTeamOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingResolvedVisibilityTeamOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingResolvedVisibilityTeamOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamOnly = "team_only"
    }
}
