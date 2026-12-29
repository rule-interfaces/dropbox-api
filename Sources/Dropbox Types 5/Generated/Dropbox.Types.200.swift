import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamNamespacesNamespaceTypeTeamMemberRoot: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamNamespacesNamespaceTypeTeamMemberRoot.Tag

        public init() {
            self.tag = .teamMemberRoot
        }

        private init(tag: Dropbox.TeamNamespacesNamespaceTypeTeamMemberRoot.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamNamespacesNamespaceTypeTeamMemberRoot.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamNamespacesNamespaceTypeTeamMemberRoot {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMemberRoot = "team_member_root"
    }
}
