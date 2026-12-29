public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamMobileClientPlatform: Hashable, Sendable, JSON.Coded {
        indirect case iphone(Dropbox.TeamMobileClientPlatformIphone)
        indirect case ipad(Dropbox.TeamMobileClientPlatformIpad)
        indirect case android(Dropbox.TeamMobileClientPlatformAndroid)
        indirect case windowsPhone(Dropbox.TeamMobileClientPlatformWindowsPhone)
        indirect case blackberry(Dropbox.TeamMobileClientPlatformBlackberry)
        case other(JSON)
    }
}

extension Dropbox.TeamMobileClientPlatform {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("iphone") { return .iphone(try Dropbox.TeamMobileClientPlatformIphone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("ipad") { return .ipad(try Dropbox.TeamMobileClientPlatformIpad.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("android") { return .android(try Dropbox.TeamMobileClientPlatformAndroid.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("windows_phone") { return .windowsPhone(try Dropbox.TeamMobileClientPlatformWindowsPhone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("blackberry") { return .blackberry(try Dropbox.TeamMobileClientPlatformBlackberry.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .iphone(let value): try Dropbox.TeamMobileClientPlatformIphone.coder.json(value)
                case .ipad(let value): try Dropbox.TeamMobileClientPlatformIpad.coder.json(value)
                case .android(let value): try Dropbox.TeamMobileClientPlatformAndroid.coder.json(value)
                case .windowsPhone(let value): try Dropbox.TeamMobileClientPlatformWindowsPhone.coder.json(value)
                case .blackberry(let value): try Dropbox.TeamMobileClientPlatformBlackberry.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
