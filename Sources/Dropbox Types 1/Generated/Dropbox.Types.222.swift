import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLegalHoldStatusActivating: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLegalHoldStatusActivating.Tag

        public init() {
            self.tag = .activating
        }

        private init(tag: Dropbox.TeamLegalHoldStatusActivating.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLegalHoldStatusActivating.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLegalHoldStatusActivating {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case activating
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLegalHoldStatusUpdating: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLegalHoldStatusUpdating.Tag

        public init() {
            self.tag = .updating
        }

        private init(tag: Dropbox.TeamLegalHoldStatusUpdating.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLegalHoldStatusUpdating.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLegalHoldStatusUpdating {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updating
    }
}
