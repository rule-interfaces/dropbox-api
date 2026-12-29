import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeOrganizeFolderWithTidy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeOrganizeFolderWithTidy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .organizeFolderWithTidy
        }

        private init(tag: Dropbox.TeamLogEventTypeOrganizeFolderWithTidy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeOrganizeFolderWithTidy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeOrganizeFolderWithTidy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizeFolderWithTidy = "organize_folder_with_tidy"
    }
}
