public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogMediaHubSharedLinkTargetType: Hashable, Sendable, JSON.Coded {
        indirect case bundle(Dropbox.TeamLogMediaHubSharedLinkTargetTypeBundle)
        indirect case project(Dropbox.TeamLogMediaHubSharedLinkTargetTypeProject)
        case other(JSON)
    }
}

extension Dropbox.TeamLogMediaHubSharedLinkTargetType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("bundle") { return .bundle(try Dropbox.TeamLogMediaHubSharedLinkTargetTypeBundle.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("project") { return .project(try Dropbox.TeamLogMediaHubSharedLinkTargetTypeProject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bundle(let value): try Dropbox.TeamLogMediaHubSharedLinkTargetTypeBundle.coder.json(value)
                case .project(let value): try Dropbox.TeamLogMediaHubSharedLinkTargetTypeProject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
