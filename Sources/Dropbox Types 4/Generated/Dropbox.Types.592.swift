import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTimeUnitMonths: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTimeUnitMonths.Tag

        public init() {
            self.tag = .months
        }

        private init(tag: Dropbox.TeamLogTimeUnitMonths.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTimeUnitMonths.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTimeUnitMonths {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case months
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTimeUnitSeconds: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTimeUnitSeconds.Tag

        public init() {
            self.tag = .seconds
        }

        private init(tag: Dropbox.TeamLogTimeUnitSeconds.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTimeUnitSeconds.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTimeUnitSeconds {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case seconds
    }
}
