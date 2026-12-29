import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDashStackSharingScopeInvited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDashStackSharingScopeInvited.Tag

        public init() {
            self.tag = .invited
        }

        private init(tag: Dropbox.TeamLogDashStackSharingScopeInvited.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDashStackSharingScopeInvited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDashStackSharingScopeInvited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invited
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDashStackSharingScopePublic: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDashStackSharingScopePublic.Tag

        public init() {
            self.tag = .`public`
        }

        private init(tag: Dropbox.TeamLogDashStackSharingScopePublic.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDashStackSharingScopePublic.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDashStackSharingScopePublic {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}
