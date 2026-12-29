import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMobileClientPlatformWindowsPhone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMobileClientPlatformWindowsPhone.Tag

        public init() {
            self.tag = .windowsPhone
        }

        private init(tag: Dropbox.TeamMobileClientPlatformWindowsPhone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamMobileClientPlatformWindowsPhone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMobileClientPlatformWindowsPhone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case windowsPhone = "windows_phone"
    }
}
