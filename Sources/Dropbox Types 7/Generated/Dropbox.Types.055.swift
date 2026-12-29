public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum UsersCommonAccountType: Hashable, Sendable, JSON.Coded {
        indirect case basic(Dropbox.UsersCommonAccountTypeBasic)
        indirect case pro(Dropbox.UsersCommonAccountTypePro)
        indirect case business(Dropbox.UsersCommonAccountTypeBusiness)
        case other(JSON)
    }
}

extension Dropbox.UsersCommonAccountType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("basic") { return .basic(try Dropbox.UsersCommonAccountTypeBasic.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("pro") { return .pro(try Dropbox.UsersCommonAccountTypePro.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("business") { return .business(try Dropbox.UsersCommonAccountTypeBusiness.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .basic(let value): try Dropbox.UsersCommonAccountTypeBasic.coder.json(value)
                case .pro(let value): try Dropbox.UsersCommonAccountTypePro.coder.json(value)
                case .business(let value): try Dropbox.UsersCommonAccountTypeBusiness.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
