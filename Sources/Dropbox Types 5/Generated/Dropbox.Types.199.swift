import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamNamespacesNamespaceTypeTeamMemberFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamNamespacesNamespaceTypeTeamMemberFolder.Tag

        public init() {
            self.tag = .teamMemberFolder
        }

        private init(tag: Dropbox.TeamNamespacesNamespaceTypeTeamMemberFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamNamespacesNamespaceTypeTeamMemberFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamNamespacesNamespaceTypeTeamMemberFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMemberFolder = "team_member_folder"
    }
}
