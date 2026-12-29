import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsOrganizeFolderWithTidyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsOrganizeFolderWithTidyDetails.Tag

        public init() {
            self.tag = .organizeFolderWithTidyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsOrganizeFolderWithTidyDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsOrganizeFolderWithTidyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsOrganizeFolderWithTidyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizeFolderWithTidyDetails = "organize_folder_with_tidy_details"
    }
}
