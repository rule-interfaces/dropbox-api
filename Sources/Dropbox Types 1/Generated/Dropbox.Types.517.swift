import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAccountStateLocked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAccountStateLocked.Tag

        public init() {
            self.tag = .locked
        }

        private init(tag: Dropbox.TeamLogAccountStateLocked.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAccountStateLocked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAccountStateLocked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case locked
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAccountStateUnlocked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAccountStateUnlocked.Tag

        public init() {
            self.tag = .unlocked
        }

        private init(tag: Dropbox.TeamLogAccountStateUnlocked.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAccountStateUnlocked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAccountStateUnlocked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unlocked
    }
}
