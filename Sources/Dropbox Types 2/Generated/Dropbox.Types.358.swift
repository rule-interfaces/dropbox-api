import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberFolderContentsAccessedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberFolderContentsAccessedDetails.Tag

        public init() {
            self.tag = .memberFolderContentsAccessedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberFolderContentsAccessedDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberFolderContentsAccessedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberFolderContentsAccessedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberFolderContentsAccessedDetails = "member_folder_contents_accessed_details"
    }
}
