import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamFolderPermanentlyDeleteDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamFolderPermanentlyDeleteDetails.Tag

        public init() {
            self.tag = .teamFolderPermanentlyDeleteDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamFolderPermanentlyDeleteDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamFolderPermanentlyDeleteDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamFolderPermanentlyDeleteDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderPermanentlyDeleteDetails = "team_folder_permanently_delete_details"
    }
}
