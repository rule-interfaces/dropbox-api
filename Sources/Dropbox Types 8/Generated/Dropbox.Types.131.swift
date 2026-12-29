import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamUserAddResultUnverified: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamUserAddResultUnverified.Tag
        public var unverified: Dropbox.TeamUserSelectorArg

        public init(unverified: Dropbox.TeamUserSelectorArg) {
            self.unverified = unverified
            self.tag = .unverified
        }

        private init(tag: Dropbox.TeamUserAddResultUnverified.Tag, unverified: Dropbox.TeamUserSelectorArg) {
            self.tag = tag
            self.unverified = unverified
        }
    }
}

extension Dropbox.TeamUserAddResultUnverified.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamUserAddResultUnverified {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unverified
    }
}
