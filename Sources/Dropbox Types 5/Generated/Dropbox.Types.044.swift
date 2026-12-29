public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesPaperDocUpdatePolicy: Hashable, Sendable, JSON.Coded {
        indirect case update(Dropbox.FilesPaperDocUpdatePolicyUpdate)
        indirect case overwrite(Dropbox.FilesPaperDocUpdatePolicyOverwrite)
        indirect case prepend(Dropbox.FilesPaperDocUpdatePolicyPrepend)
        indirect case append(Dropbox.FilesPaperDocUpdatePolicyAppend)
        case other(JSON)
    }
}

extension Dropbox.FilesPaperDocUpdatePolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("update") { return .update(try Dropbox.FilesPaperDocUpdatePolicyUpdate.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("overwrite") { return .overwrite(try Dropbox.FilesPaperDocUpdatePolicyOverwrite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("prepend") { return .prepend(try Dropbox.FilesPaperDocUpdatePolicyPrepend.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("append") { return .append(try Dropbox.FilesPaperDocUpdatePolicyAppend.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .update(let value): try Dropbox.FilesPaperDocUpdatePolicyUpdate.coder.json(value)
                case .overwrite(let value): try Dropbox.FilesPaperDocUpdatePolicyOverwrite.coder.json(value)
                case .prepend(let value): try Dropbox.FilesPaperDocUpdatePolicyPrepend.coder.json(value)
                case .append(let value): try Dropbox.FilesPaperDocUpdatePolicyAppend.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
