import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperDocTeamInvite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperDocTeamInvite.Tag

        public init() {
            self.tag = .paperDocTeamInvite
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperDocTeamInvite.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperDocTeamInvite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperDocTeamInvite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocTeamInvite = "paper_doc_team_invite"
    }
}
