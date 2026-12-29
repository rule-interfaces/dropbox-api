public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingAlphaResolvedVisibility: Hashable, Sendable, JSON.Coded {
        indirect case `public`(Dropbox.SharingAlphaResolvedVisibilityPublic)
        indirect case teamOnly(Dropbox.SharingAlphaResolvedVisibilityTeamOnly)
        indirect case password(Dropbox.SharingAlphaResolvedVisibilityPassword)
        indirect case teamAndPassword(Dropbox.SharingAlphaResolvedVisibilityTeamAndPassword)
        indirect case sharedFolderOnly(Dropbox.SharingAlphaResolvedVisibilitySharedFolderOnly)
        indirect case noOne(Dropbox.SharingAlphaResolvedVisibilityNoOne)
        indirect case onlyYou(Dropbox.SharingAlphaResolvedVisibilityOnlyYou)
        case other(JSON)
    }
}

extension Dropbox.SharingAlphaResolvedVisibility {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("public") { return .`public`(try Dropbox.SharingAlphaResolvedVisibilityPublic.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_only") { return .teamOnly(try Dropbox.SharingAlphaResolvedVisibilityTeamOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("password") { return .password(try Dropbox.SharingAlphaResolvedVisibilityPassword.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_and_password") { return .teamAndPassword(try Dropbox.SharingAlphaResolvedVisibilityTeamAndPassword.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_folder_only") { return .sharedFolderOnly(try Dropbox.SharingAlphaResolvedVisibilitySharedFolderOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("no_one") { return .noOne(try Dropbox.SharingAlphaResolvedVisibilityNoOne.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("only_you") { return .onlyYou(try Dropbox.SharingAlphaResolvedVisibilityOnlyYou.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`public`(let value): try Dropbox.SharingAlphaResolvedVisibilityPublic.coder.json(value)
                case .teamOnly(let value): try Dropbox.SharingAlphaResolvedVisibilityTeamOnly.coder.json(value)
                case .password(let value): try Dropbox.SharingAlphaResolvedVisibilityPassword.coder.json(value)
                case .teamAndPassword(let value): try Dropbox.SharingAlphaResolvedVisibilityTeamAndPassword.coder.json(value)
                case .sharedFolderOnly(let value): try Dropbox.SharingAlphaResolvedVisibilitySharedFolderOnly.coder.json(value)
                case .noOne(let value): try Dropbox.SharingAlphaResolvedVisibilityNoOne.coder.json(value)
                case .onlyYou(let value): try Dropbox.SharingAlphaResolvedVisibilityOnlyYou.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
