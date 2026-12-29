import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTimeUnitDays: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTimeUnitDays.Tag

        public init() {
            self.tag = .days
        }

        private init(tag: Dropbox.TeamLogTimeUnitDays.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTimeUnitDays.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTimeUnitDays {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case days
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTimeUnitHours: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTimeUnitHours.Tag

        public init() {
            self.tag = .hours
        }

        private init(tag: Dropbox.TeamLogTimeUnitHours.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTimeUnitHours.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTimeUnitHours {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hours
    }
}
