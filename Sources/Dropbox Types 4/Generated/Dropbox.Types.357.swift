import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLockStatusLocked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLockStatusLocked.Tag

        public init() {
            self.tag = .locked
        }

        private init(tag: Dropbox.TeamLogLockStatusLocked.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogLockStatusLocked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLockStatusLocked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case locked
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLockStatusUnlocked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLockStatusUnlocked.Tag

        public init() {
            self.tag = .unlocked
        }

        private init(tag: Dropbox.TeamLogLockStatusUnlocked.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogLockStatusUnlocked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLockStatusUnlocked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unlocked
    }
}
