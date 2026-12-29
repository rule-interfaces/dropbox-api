public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamDesktopPlatform: Hashable, Sendable, JSON.Coded {
        indirect case windows(Dropbox.TeamDesktopPlatformWindows)
        indirect case mac(Dropbox.TeamDesktopPlatformMac)
        indirect case linux(Dropbox.TeamDesktopPlatformLinux)
        case other(JSON)
    }
}

extension Dropbox.TeamDesktopPlatform {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("windows") { return .windows(try Dropbox.TeamDesktopPlatformWindows.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("mac") { return .mac(try Dropbox.TeamDesktopPlatformMac.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("linux") { return .linux(try Dropbox.TeamDesktopPlatformLinux.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .windows(let value): try Dropbox.TeamDesktopPlatformWindows.coder.json(value)
                case .mac(let value): try Dropbox.TeamDesktopPlatformMac.coder.json(value)
                case .linux(let value): try Dropbox.TeamDesktopPlatformLinux.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
