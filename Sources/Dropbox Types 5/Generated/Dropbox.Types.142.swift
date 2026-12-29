import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersCommonAccountTypePro: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.UsersCommonAccountTypePro.Tag

        public init() {
            self.tag = .pro
        }

        private init(tag: Dropbox.UsersCommonAccountTypePro.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.UsersCommonAccountTypePro.Tag {
    public var description: String { rawValue }
}

extension Dropbox.UsersCommonAccountTypePro {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pro
    }
}
