public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SeenStatePlatformType: Hashable, Sendable, JSON.Coded {
        indirect case web(Dropbox.SeenStatePlatformTypeWeb)
        indirect case desktop(Dropbox.SeenStatePlatformTypeDesktop)
        indirect case mobileIos(Dropbox.SeenStatePlatformTypeMobileIos)
        indirect case mobileAndroid(Dropbox.SeenStatePlatformTypeMobileAndroid)
        indirect case api(Dropbox.SeenStatePlatformTypeApi)
        indirect case unknown(Dropbox.SeenStatePlatformTypeUnknown)
        indirect case mobile(Dropbox.SeenStatePlatformTypeMobile)
        case other(JSON)
    }
}

extension Dropbox.SeenStatePlatformType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("web") { return .web(try Dropbox.SeenStatePlatformTypeWeb.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("desktop") { return .desktop(try Dropbox.SeenStatePlatformTypeDesktop.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("mobile_ios") { return .mobileIos(try Dropbox.SeenStatePlatformTypeMobileIos.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("mobile_android") { return .mobileAndroid(try Dropbox.SeenStatePlatformTypeMobileAndroid.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("api") { return .api(try Dropbox.SeenStatePlatformTypeApi.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unknown") { return .unknown(try Dropbox.SeenStatePlatformTypeUnknown.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("mobile") { return .mobile(try Dropbox.SeenStatePlatformTypeMobile.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .web(let value): try Dropbox.SeenStatePlatformTypeWeb.coder.json(value)
                case .desktop(let value): try Dropbox.SeenStatePlatformTypeDesktop.coder.json(value)
                case .mobileIos(let value): try Dropbox.SeenStatePlatformTypeMobileIos.coder.json(value)
                case .mobileAndroid(let value): try Dropbox.SeenStatePlatformTypeMobileAndroid.coder.json(value)
                case .api(let value): try Dropbox.SeenStatePlatformTypeApi.coder.json(value)
                case .unknown(let value): try Dropbox.SeenStatePlatformTypeUnknown.coder.json(value)
                case .mobile(let value): try Dropbox.SeenStatePlatformTypeMobile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
