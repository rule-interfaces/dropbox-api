import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperFolderDeletedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperFolderDeletedDetails.Tag
        public var eventUuid: String

        public init(eventUuid: String) {
            self.eventUuid = eventUuid
            self.tag = .paperFolderDeletedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperFolderDeletedDetails.Tag, eventUuid: String) {
            self.tag = tag
            self.eventUuid = eventUuid
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperFolderDeletedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperFolderDeletedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperFolderDeletedDetails = "paper_folder_deleted_details"
    }
}
