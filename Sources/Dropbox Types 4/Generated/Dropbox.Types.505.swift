import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSpaceCapsTypeHard: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSpaceCapsTypeHard.Tag

        public init() {
            self.tag = .hard
        }

        private init(tag: Dropbox.TeamLogSpaceCapsTypeHard.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSpaceCapsTypeHard.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSpaceCapsTypeHard {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hard
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSpaceCapsTypeOff: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSpaceCapsTypeOff.Tag

        public init() {
            self.tag = .off
        }

        private init(tag: Dropbox.TeamLogSpaceCapsTypeOff.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSpaceCapsTypeOff.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSpaceCapsTypeOff {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case off
    }
}
