import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamMergeRequestExpiredExtraDetailsSecondaryTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTeamMergeRequestExpiredExtraDetailsSecondaryTeam.Tag
        public var sentTo: String

        public init(sentTo: String) {
            self.sentTo = sentTo
            self.tag = .secondaryTeam
        }

        private init(tag: Dropbox.TeamLogTeamMergeRequestExpiredExtraDetailsSecondaryTeam.Tag, sentTo: String) {
            self.tag = tag
            self.sentTo = sentTo
        }
    }
}

extension Dropbox.TeamLogTeamMergeRequestExpiredExtraDetailsSecondaryTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTeamMergeRequestExpiredExtraDetailsSecondaryTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secondaryTeam = "secondary_team"
    }
}
