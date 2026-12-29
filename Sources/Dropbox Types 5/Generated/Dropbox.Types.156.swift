import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMobileClientPlatformAndroid: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMobileClientPlatformAndroid.Tag

        public init() {
            self.tag = .android
        }

        private init(tag: Dropbox.TeamMobileClientPlatformAndroid.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamMobileClientPlatformAndroid.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMobileClientPlatformAndroid {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case android
    }
}
