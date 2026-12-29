import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHasTeamSharedDropboxValueHasTeamSharedDropbox: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamHasTeamSharedDropboxValueHasTeamSharedDropbox.Tag
        public var hasTeamSharedDropbox: Bool?

        public init(hasTeamSharedDropbox: Bool? = nil) {
            self.hasTeamSharedDropbox = hasTeamSharedDropbox
            self.tag = .hasTeamSharedDropbox
        }

        private init(tag: Dropbox.TeamHasTeamSharedDropboxValueHasTeamSharedDropbox.Tag, hasTeamSharedDropbox: Bool?) {
            self.tag = tag
            self.hasTeamSharedDropbox = hasTeamSharedDropbox
        }
    }
}

extension Dropbox.TeamHasTeamSharedDropboxValueHasTeamSharedDropbox.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamHasTeamSharedDropboxValueHasTeamSharedDropbox {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hasTeamSharedDropbox = "has_team_shared_dropbox"
    }
}
