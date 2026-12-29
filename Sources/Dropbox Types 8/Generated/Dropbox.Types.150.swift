import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersUserFeatureValueTeamSharedDropbox: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.UsersUserFeatureValueTeamSharedDropbox.Tag
        public var teamSharedDropbox: Dropbox.UsersTeamSharedDropboxValue

        public init(teamSharedDropbox: Dropbox.UsersTeamSharedDropboxValue) {
            self.teamSharedDropbox = teamSharedDropbox
            self.tag = .teamSharedDropbox
        }

        private init(tag: Dropbox.UsersUserFeatureValueTeamSharedDropbox.Tag, teamSharedDropbox: Dropbox.UsersTeamSharedDropboxValue) {
            self.tag = tag
            self.teamSharedDropbox = teamSharedDropbox
        }
    }
}

extension Dropbox.UsersUserFeatureValueTeamSharedDropbox.Tag {
    public var description: String { rawValue }
}

extension Dropbox.UsersUserFeatureValueTeamSharedDropbox {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamSharedDropbox = "team_shared_dropbox"
    }
}
