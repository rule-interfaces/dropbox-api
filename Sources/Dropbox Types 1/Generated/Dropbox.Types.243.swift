import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryTrustedTeams: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryTrustedTeams.Tag

        public init() {
            self.tag = .trustedTeams
        }

        private init(tag: Dropbox.TeamLogEventCategoryTrustedTeams.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryTrustedTeams.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryTrustedTeams {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case trustedTeams = "trusted_teams"
    }
}
