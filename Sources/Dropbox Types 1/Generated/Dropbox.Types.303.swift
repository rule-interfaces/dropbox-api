import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogActorLogInfoAnonymous: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogActorLogInfoAnonymous.Tag

        public init() {
            self.tag = .anonymous
        }

        private init(tag: Dropbox.TeamLogActorLogInfoAnonymous.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogActorLogInfoAnonymous.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogActorLogInfoAnonymous {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anonymous
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogActorLogInfoDropbox: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogActorLogInfoDropbox.Tag

        public init() {
            self.tag = .dropbox
        }

        private init(tag: Dropbox.TeamLogActorLogInfoDropbox.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogActorLogInfoDropbox.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogActorLogInfoDropbox {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dropbox
    }
}
