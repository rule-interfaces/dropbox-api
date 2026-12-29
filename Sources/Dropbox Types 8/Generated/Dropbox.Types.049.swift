public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamTeamFolderGetInfoItem: Hashable, Sendable, JSON.Coded {
        indirect case idNotFound(Dropbox.TeamTeamFolderGetInfoItemIdNotFound)
        indirect case teamFolderMetadata(Dropbox.TeamTeamFolderGetInfoItemTeamFolderMetadata)
        case other(JSON)
    }
}

extension Dropbox.TeamTeamFolderGetInfoItem {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("team_folder_metadata") { return .teamFolderMetadata(try Dropbox.TeamTeamFolderGetInfoItemTeamFolderMetadata.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("id_not_found") { return .idNotFound(try Dropbox.TeamTeamFolderGetInfoItemIdNotFound.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .idNotFound(let value): try Dropbox.TeamTeamFolderGetInfoItemIdNotFound.coder.json(value)
                case .teamFolderMetadata(let value): try Dropbox.TeamTeamFolderGetInfoItemTeamFolderMetadata.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
