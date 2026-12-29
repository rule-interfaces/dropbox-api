import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersUserFeatureTeamSharedDropbox: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.UsersUserFeatureTeamSharedDropbox.Tag

        public init() {
            self.tag = .teamSharedDropbox
        }

        private init(tag: Dropbox.UsersUserFeatureTeamSharedDropbox.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.UsersUserFeatureTeamSharedDropbox.Tag {
    public var description: String { rawValue }
}

extension Dropbox.UsersUserFeatureTeamSharedDropbox {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamSharedDropbox = "team_shared_dropbox"
    }
}
