import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharedLinkVisibilityPublic: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharedLinkVisibilityPublic.Tag

        public init() {
            self.tag = .`public`
        }

        private init(tag: Dropbox.TeamLogSharedLinkVisibilityPublic.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharedLinkVisibilityPublic.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharedLinkVisibilityPublic {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharedLinkVisibilityTeamOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharedLinkVisibilityTeamOnly.Tag

        public init() {
            self.tag = .teamOnly
        }

        private init(tag: Dropbox.TeamLogSharedLinkVisibilityTeamOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharedLinkVisibilityTeamOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharedLinkVisibilityTeamOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamOnly = "team_only"
    }
}
