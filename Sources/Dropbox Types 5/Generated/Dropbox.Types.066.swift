public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum PaperPaperDocUpdatePolicy: Hashable, Sendable, JSON.Coded {
        indirect case append(Dropbox.PaperPaperDocUpdatePolicyAppend)
        indirect case prepend(Dropbox.PaperPaperDocUpdatePolicyPrepend)
        indirect case overwriteAll(Dropbox.PaperPaperDocUpdatePolicyOverwriteAll)
        case other(JSON)
    }
}

extension Dropbox.PaperPaperDocUpdatePolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("append") { return .append(try Dropbox.PaperPaperDocUpdatePolicyAppend.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("prepend") { return .prepend(try Dropbox.PaperPaperDocUpdatePolicyPrepend.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("overwrite_all") { return .overwriteAll(try Dropbox.PaperPaperDocUpdatePolicyOverwriteAll.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .append(let value): try Dropbox.PaperPaperDocUpdatePolicyAppend.coder.json(value)
                case .prepend(let value): try Dropbox.PaperPaperDocUpdatePolicyPrepend.coder.json(value)
                case .overwriteAll(let value): try Dropbox.PaperPaperDocUpdatePolicyOverwriteAll.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
