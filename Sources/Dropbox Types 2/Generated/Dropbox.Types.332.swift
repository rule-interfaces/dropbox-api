import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsUndoOrganizeFolderWithTidyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsUndoOrganizeFolderWithTidyDetails.Tag

        public init() {
            self.tag = .undoOrganizeFolderWithTidyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsUndoOrganizeFolderWithTidyDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsUndoOrganizeFolderWithTidyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsUndoOrganizeFolderWithTidyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case undoOrganizeFolderWithTidyDetails = "undo_organize_folder_with_tidy_details"
    }
}
