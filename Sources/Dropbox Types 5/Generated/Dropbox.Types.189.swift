import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamMemberAddV2ResultUserOnAnotherTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMemberAddV2ResultUserOnAnotherTeam.Tag
        public var userOnAnotherTeam: String?

        public init(userOnAnotherTeam: String? = nil) {
            self.userOnAnotherTeam = userOnAnotherTeam
            self.tag = .userOnAnotherTeam
        }

        private init(tag: Dropbox.TeamMemberAddV2ResultUserOnAnotherTeam.Tag, userOnAnotherTeam: String?) {
            self.tag = tag
            self.userOnAnotherTeam = userOnAnotherTeam
        }
    }
}

extension Dropbox.TeamMemberAddV2ResultUserOnAnotherTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMemberAddV2ResultUserOnAnotherTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userOnAnotherTeam = "user_on_another_team"
    }
}
