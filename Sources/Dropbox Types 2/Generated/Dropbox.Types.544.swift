import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamFolderRenameDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamFolderRenameDetails.Tag
        public var newFolderName: String
        public var previousFolderName: String

        public init(newFolderName: String, previousFolderName: String) {
            self.newFolderName = newFolderName
            self.previousFolderName = previousFolderName
            self.tag = .teamFolderRenameDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamFolderRenameDetails.Tag, newFolderName: String, previousFolderName: String) {
            self.tag = tag
            self.newFolderName = newFolderName
            self.previousFolderName = previousFolderName
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamFolderRenameDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamFolderRenameDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderRenameDetails = "team_folder_rename_details"
    }
}
