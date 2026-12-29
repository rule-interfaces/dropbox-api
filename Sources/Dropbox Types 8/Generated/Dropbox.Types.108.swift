public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum UsersUserFeatureValue: Hashable, Sendable, JSON.Coded {
        indirect case paperAsFiles(Dropbox.UsersUserFeatureValuePaperAsFiles)
        indirect case fileLocking(Dropbox.UsersUserFeatureValueFileLocking)
        indirect case teamSharedDropbox(Dropbox.UsersUserFeatureValueTeamSharedDropbox)
        indirect case distinctMemberHome(Dropbox.UsersUserFeatureValueDistinctMemberHome)
        case other(JSON)
    }
}

extension Dropbox.UsersUserFeatureValue {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("paper_as_files") { return .paperAsFiles(try Dropbox.UsersUserFeatureValuePaperAsFiles.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_locking") { return .fileLocking(try Dropbox.UsersUserFeatureValueFileLocking.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_shared_dropbox") { return .teamSharedDropbox(try Dropbox.UsersUserFeatureValueTeamSharedDropbox.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("distinct_member_home") { return .distinctMemberHome(try Dropbox.UsersUserFeatureValueDistinctMemberHome.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paperAsFiles(let value): try Dropbox.UsersUserFeatureValuePaperAsFiles.coder.json(value)
                case .fileLocking(let value): try Dropbox.UsersUserFeatureValueFileLocking.coder.json(value)
                case .teamSharedDropbox(let value): try Dropbox.UsersUserFeatureValueTeamSharedDropbox.coder.json(value)
                case .distinctMemberHome(let value): try Dropbox.UsersUserFeatureValueDistinctMemberHome.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
