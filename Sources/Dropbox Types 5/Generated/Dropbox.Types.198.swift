import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamNamespacesNamespaceTypeTeamFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamNamespacesNamespaceTypeTeamFolder.Tag

        public init() {
            self.tag = .teamFolder
        }

        private init(tag: Dropbox.TeamNamespacesNamespaceTypeTeamFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamNamespacesNamespaceTypeTeamFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamNamespacesNamespaceTypeTeamFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolder = "team_folder"
    }
}
