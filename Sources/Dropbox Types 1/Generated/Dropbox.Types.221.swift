import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLegalHoldStatusActive: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLegalHoldStatusActive.Tag

        public init() {
            self.tag = .active
        }

        private init(tag: Dropbox.TeamLegalHoldStatusActive.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLegalHoldStatusActive.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLegalHoldStatusActive {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case active
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLegalHoldStatusReleased: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLegalHoldStatusReleased.Tag

        public init() {
            self.tag = .released
        }

        private init(tag: Dropbox.TeamLegalHoldStatusReleased.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLegalHoldStatusReleased.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLegalHoldStatusReleased {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case released
    }
}
