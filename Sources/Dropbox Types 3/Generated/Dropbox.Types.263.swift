import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamFolderChangeStatus: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamFolderChangeStatus.Tag

        public init() {
            self.tag = .teamFolderChangeStatus
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamFolderChangeStatus.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamFolderChangeStatus.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamFolderChangeStatus {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderChangeStatus = "team_folder_change_status"
    }
}
