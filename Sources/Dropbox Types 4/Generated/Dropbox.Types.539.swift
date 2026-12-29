import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharingFolderJoinPolicyFromTeamOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharingFolderJoinPolicyFromTeamOnly.Tag

        public init() {
            self.tag = .fromTeamOnly
        }

        private init(tag: Dropbox.TeamLogSharingFolderJoinPolicyFromTeamOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharingFolderJoinPolicyFromTeamOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharingFolderJoinPolicyFromTeamOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fromTeamOnly = "from_team_only"
    }
}
