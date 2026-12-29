import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMobileClientPlatformBlackberry: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMobileClientPlatformBlackberry.Tag

        public init() {
            self.tag = .blackberry
        }

        private init(tag: Dropbox.TeamMobileClientPlatformBlackberry.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamMobileClientPlatformBlackberry.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMobileClientPlatformBlackberry {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blackberry
    }
}
