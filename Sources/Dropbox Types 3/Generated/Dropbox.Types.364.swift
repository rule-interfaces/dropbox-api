import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamMergeRequestRevoked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamMergeRequestRevoked.Tag

        public init() {
            self.tag = .teamMergeRequestRevoked
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamMergeRequestRevoked.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamMergeRequestRevoked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamMergeRequestRevoked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestRevoked = "team_merge_request_revoked"
    }
}
