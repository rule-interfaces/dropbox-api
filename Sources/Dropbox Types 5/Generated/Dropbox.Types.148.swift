public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingResolvedVisibility: Hashable, Sendable, JSON.Coded {
        indirect case `public`(Dropbox.SharingResolvedVisibilityPublic)
        indirect case teamOnly(Dropbox.SharingResolvedVisibilityTeamOnly)
        indirect case password(Dropbox.SharingResolvedVisibilityPassword)
        indirect case teamAndPassword(Dropbox.SharingResolvedVisibilityTeamAndPassword)
        indirect case sharedFolderOnly(Dropbox.SharingResolvedVisibilitySharedFolderOnly)
        indirect case noOne(Dropbox.SharingResolvedVisibilityNoOne)
        indirect case onlyYou(Dropbox.SharingResolvedVisibilityOnlyYou)
        case other(JSON)
    }
}

extension Dropbox.SharingResolvedVisibility {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("public") { return .`public`(try Dropbox.SharingResolvedVisibilityPublic.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_only") { return .teamOnly(try Dropbox.SharingResolvedVisibilityTeamOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("password") { return .password(try Dropbox.SharingResolvedVisibilityPassword.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_and_password") { return .teamAndPassword(try Dropbox.SharingResolvedVisibilityTeamAndPassword.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_folder_only") { return .sharedFolderOnly(try Dropbox.SharingResolvedVisibilitySharedFolderOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("no_one") { return .noOne(try Dropbox.SharingResolvedVisibilityNoOne.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("only_you") { return .onlyYou(try Dropbox.SharingResolvedVisibilityOnlyYou.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`public`(let value): try Dropbox.SharingResolvedVisibilityPublic.coder.json(value)
                case .teamOnly(let value): try Dropbox.SharingResolvedVisibilityTeamOnly.coder.json(value)
                case .password(let value): try Dropbox.SharingResolvedVisibilityPassword.coder.json(value)
                case .teamAndPassword(let value): try Dropbox.SharingResolvedVisibilityTeamAndPassword.coder.json(value)
                case .sharedFolderOnly(let value): try Dropbox.SharingResolvedVisibilitySharedFolderOnly.coder.json(value)
                case .noOne(let value): try Dropbox.SharingResolvedVisibilityNoOne.coder.json(value)
                case .onlyYou(let value): try Dropbox.SharingResolvedVisibilityOnlyYou.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
