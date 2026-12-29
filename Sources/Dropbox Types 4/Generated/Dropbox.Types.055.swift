import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocTeamInvite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocTeamInvite.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocTeamInvite
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocTeamInvite.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocTeamInvite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocTeamInvite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocTeamInvite = "paper_doc_team_invite"
    }
}
