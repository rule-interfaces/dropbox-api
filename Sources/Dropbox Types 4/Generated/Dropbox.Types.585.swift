import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamMergeRequestCanceledExtraDetailsSecondaryTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTeamMergeRequestCanceledExtraDetailsSecondaryTeam.Tag
        public var sentBy: String
        public var sentTo: String

        public init(sentBy: String, sentTo: String) {
            self.sentBy = sentBy
            self.sentTo = sentTo
            self.tag = .secondaryTeam
        }

        private init(tag: Dropbox.TeamLogTeamMergeRequestCanceledExtraDetailsSecondaryTeam.Tag, sentBy: String, sentTo: String) {
            self.tag = tag
            self.sentBy = sentBy
            self.sentTo = sentTo
        }
    }
}

extension Dropbox.TeamLogTeamMergeRequestCanceledExtraDetailsSecondaryTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTeamMergeRequestCanceledExtraDetailsSecondaryTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secondaryTeam = "secondary_team"
    }
}
