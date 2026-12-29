import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamFeatureValueHasTeamSharedDropbox: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamFeatureValueHasTeamSharedDropbox.Tag
        public var hasTeamSharedDropbox: Dropbox.TeamHasTeamSharedDropboxValue

        public init(hasTeamSharedDropbox: Dropbox.TeamHasTeamSharedDropboxValue) {
            self.hasTeamSharedDropbox = hasTeamSharedDropbox
            self.tag = .hasTeamSharedDropbox
        }

        private init(tag: Dropbox.TeamFeatureValueHasTeamSharedDropbox.Tag, hasTeamSharedDropbox: Dropbox.TeamHasTeamSharedDropboxValue) {
            self.tag = tag
            self.hasTeamSharedDropbox = hasTeamSharedDropbox
        }
    }
}

extension Dropbox.TeamFeatureValueHasTeamSharedDropbox.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamFeatureValueHasTeamSharedDropbox {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hasTeamSharedDropbox = "has_team_shared_dropbox"
    }
}
