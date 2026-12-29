public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum UsersSpaceAllocation: Hashable, Sendable, JSON.Coded {
        indirect case individual(Dropbox.UsersSpaceAllocationIndividual)
        indirect case team(Dropbox.UsersSpaceAllocationTeam)
        case other(JSON)
    }
}

extension Dropbox.UsersSpaceAllocation {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("team") { return .team(try Dropbox.UsersSpaceAllocationTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("individual") { return .individual(try Dropbox.UsersSpaceAllocationIndividual.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .individual(let value): try Dropbox.UsersSpaceAllocationIndividual.coder.json(value)
                case .team(let value): try Dropbox.UsersSpaceAllocationTeam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
