import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamMemberAddV2ResultUserAlreadyOnTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMemberAddV2ResultUserAlreadyOnTeam.Tag
        public var userAlreadyOnTeam: String?

        public init(userAlreadyOnTeam: String? = nil) {
            self.userAlreadyOnTeam = userAlreadyOnTeam
            self.tag = .userAlreadyOnTeam
        }

        private init(tag: Dropbox.TeamMemberAddV2ResultUserAlreadyOnTeam.Tag, userAlreadyOnTeam: String?) {
            self.tag = tag
            self.userAlreadyOnTeam = userAlreadyOnTeam
        }
    }
}

extension Dropbox.TeamMemberAddV2ResultUserAlreadyOnTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMemberAddV2ResultUserAlreadyOnTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userAlreadyOnTeam = "user_already_on_team"
    }
}
