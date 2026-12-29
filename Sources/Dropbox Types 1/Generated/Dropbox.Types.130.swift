import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamAdminTierTeamAdmin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamAdminTierTeamAdmin.Tag

        public init() {
            self.tag = .teamAdmin
        }

        private init(tag: Dropbox.TeamAdminTierTeamAdmin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamAdminTierTeamAdmin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamAdminTierTeamAdmin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamAdmin = "team_admin"
    }
}
