import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsCreateFolderDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsCreateFolderDetails.Tag

        public init() {
            self.tag = .createFolderDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsCreateFolderDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsCreateFolderDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsCreateFolderDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createFolderDetails = "create_folder_details"
    }
}
