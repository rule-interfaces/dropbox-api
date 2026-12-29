import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTimeUnitMilliseconds: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTimeUnitMilliseconds.Tag

        public init() {
            self.tag = .milliseconds
        }

        private init(tag: Dropbox.TeamLogTimeUnitMilliseconds.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTimeUnitMilliseconds.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTimeUnitMilliseconds {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case milliseconds
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTimeUnitMinutes: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTimeUnitMinutes.Tag

        public init() {
            self.tag = .minutes
        }

        private init(tag: Dropbox.TeamLogTimeUnitMinutes.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTimeUnitMinutes.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTimeUnitMinutes {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case minutes
    }
}
