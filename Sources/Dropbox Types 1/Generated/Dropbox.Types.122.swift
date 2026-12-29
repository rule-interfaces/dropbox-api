import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamGroupAccessTypeMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamGroupAccessTypeMember.Tag

        public init() {
            self.tag = .member
        }

        private init(tag: Dropbox.TeamGroupAccessTypeMember.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamGroupAccessTypeMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamGroupAccessTypeMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case member
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamGroupAccessTypeOwner: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamGroupAccessTypeOwner.Tag

        public init() {
            self.tag = .owner
        }

        private init(tag: Dropbox.TeamGroupAccessTypeOwner.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamGroupAccessTypeOwner.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamGroupAccessTypeOwner {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case owner
    }
}
