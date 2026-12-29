import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAccountCapturePolicyAllUsers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAccountCapturePolicyAllUsers.Tag

        public init() {
            self.tag = .allUsers
        }

        private init(tag: Dropbox.TeamLogAccountCapturePolicyAllUsers.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAccountCapturePolicyAllUsers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAccountCapturePolicyAllUsers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allUsers = "all_users"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAccountCapturePolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAccountCapturePolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogAccountCapturePolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAccountCapturePolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAccountCapturePolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
