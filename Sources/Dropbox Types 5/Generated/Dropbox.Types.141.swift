import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersCommonAccountTypeBasic: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.UsersCommonAccountTypeBasic.Tag

        public init() {
            self.tag = .basic
        }

        private init(tag: Dropbox.UsersCommonAccountTypeBasic.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.UsersCommonAccountTypeBasic.Tag {
    public var description: String { rawValue }
}

extension Dropbox.UsersCommonAccountTypeBasic {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}
