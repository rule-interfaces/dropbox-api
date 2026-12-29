public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamNamespacesNamespaceType: Hashable, Sendable, JSON.Coded {
        indirect case appFolder(Dropbox.TeamNamespacesNamespaceTypeAppFolder)
        indirect case sharedFolder(Dropbox.TeamNamespacesNamespaceTypeSharedFolder)
        indirect case teamFolder(Dropbox.TeamNamespacesNamespaceTypeTeamFolder)
        indirect case teamMemberFolder(Dropbox.TeamNamespacesNamespaceTypeTeamMemberFolder)
        indirect case teamMemberRoot(Dropbox.TeamNamespacesNamespaceTypeTeamMemberRoot)
        case other(JSON)
    }
}

extension Dropbox.TeamNamespacesNamespaceType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("app_folder") { return .appFolder(try Dropbox.TeamNamespacesNamespaceTypeAppFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_folder") { return .sharedFolder(try Dropbox.TeamNamespacesNamespaceTypeSharedFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folder") { return .teamFolder(try Dropbox.TeamNamespacesNamespaceTypeTeamFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_member_folder") { return .teamMemberFolder(try Dropbox.TeamNamespacesNamespaceTypeTeamMemberFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_member_root") { return .teamMemberRoot(try Dropbox.TeamNamespacesNamespaceTypeTeamMemberRoot.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appFolder(let value): try Dropbox.TeamNamespacesNamespaceTypeAppFolder.coder.json(value)
                case .sharedFolder(let value): try Dropbox.TeamNamespacesNamespaceTypeSharedFolder.coder.json(value)
                case .teamFolder(let value): try Dropbox.TeamNamespacesNamespaceTypeTeamFolder.coder.json(value)
                case .teamMemberFolder(let value): try Dropbox.TeamNamespacesNamespaceTypeTeamMemberFolder.coder.json(value)
                case .teamMemberRoot(let value): try Dropbox.TeamNamespacesNamespaceTypeTeamMemberRoot.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
