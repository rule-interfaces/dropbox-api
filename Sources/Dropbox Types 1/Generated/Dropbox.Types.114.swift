import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamFeatureHasTeamSharedDropbox: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamFeatureHasTeamSharedDropbox.Tag

        public init() {
            self.tag = .hasTeamSharedDropbox
        }

        private init(tag: Dropbox.TeamFeatureHasTeamSharedDropbox.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamFeatureHasTeamSharedDropbox.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamFeatureHasTeamSharedDropbox {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hasTeamSharedDropbox = "has_team_shared_dropbox"
    }
}
