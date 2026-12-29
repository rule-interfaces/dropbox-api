import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMediaHubAddingPeoplePolicyTeamOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMediaHubAddingPeoplePolicyTeamOnly.Tag

        public init() {
            self.tag = .teamOnly
        }

        private init(tag: Dropbox.TeamLogMediaHubAddingPeoplePolicyTeamOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMediaHubAddingPeoplePolicyTeamOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMediaHubAddingPeoplePolicyTeamOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamOnly = "team_only"
    }
}
