import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamMemberAddResultUserOnAnotherTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMemberAddResultUserOnAnotherTeam.Tag
        public var userOnAnotherTeam: String?

        public init(userOnAnotherTeam: String? = nil) {
            self.userOnAnotherTeam = userOnAnotherTeam
            self.tag = .userOnAnotherTeam
        }

        private init(tag: Dropbox.TeamMemberAddResultUserOnAnotherTeam.Tag, userOnAnotherTeam: String?) {
            self.tag = tag
            self.userOnAnotherTeam = userOnAnotherTeam
        }
    }
}

extension Dropbox.TeamMemberAddResultUserOnAnotherTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMemberAddResultUserOnAnotherTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userOnAnotherTeam = "user_on_another_team"
    }
}
