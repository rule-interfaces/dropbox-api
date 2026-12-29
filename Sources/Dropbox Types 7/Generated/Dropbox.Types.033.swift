public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum UsersUserFeature: Hashable, Sendable, JSON.Coded {
        indirect case paperAsFiles(Dropbox.UsersUserFeaturePaperAsFiles)
        indirect case fileLocking(Dropbox.UsersUserFeatureFileLocking)
        indirect case teamSharedDropbox(Dropbox.UsersUserFeatureTeamSharedDropbox)
        indirect case distinctMemberHome(Dropbox.UsersUserFeatureDistinctMemberHome)
        case other(JSON)
    }
}

extension Dropbox.UsersUserFeature {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("paper_as_files") { return .paperAsFiles(try Dropbox.UsersUserFeaturePaperAsFiles.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_locking") { return .fileLocking(try Dropbox.UsersUserFeatureFileLocking.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_shared_dropbox") { return .teamSharedDropbox(try Dropbox.UsersUserFeatureTeamSharedDropbox.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("distinct_member_home") { return .distinctMemberHome(try Dropbox.UsersUserFeatureDistinctMemberHome.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paperAsFiles(let value): try Dropbox.UsersUserFeaturePaperAsFiles.coder.json(value)
                case .fileLocking(let value): try Dropbox.UsersUserFeatureFileLocking.coder.json(value)
                case .teamSharedDropbox(let value): try Dropbox.UsersUserFeatureTeamSharedDropbox.coder.json(value)
                case .distinctMemberHome(let value): try Dropbox.UsersUserFeatureDistinctMemberHome.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
