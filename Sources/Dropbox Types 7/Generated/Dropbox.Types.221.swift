import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamFolderChangeStatusDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamFolderChangeStatusDetails.Tag
        public var newValue: Dropbox.TeamTeamFolderStatus
        public var previousValue: Dropbox.TeamTeamFolderStatus?

        public init(newValue: Dropbox.TeamTeamFolderStatus, previousValue: Dropbox.TeamTeamFolderStatus? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .teamFolderChangeStatusDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamFolderChangeStatusDetails.Tag, newValue: Dropbox.TeamTeamFolderStatus, previousValue: Dropbox.TeamTeamFolderStatus?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamFolderChangeStatusDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamFolderChangeStatusDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderChangeStatusDetails = "team_folder_change_status_details"
    }
}
