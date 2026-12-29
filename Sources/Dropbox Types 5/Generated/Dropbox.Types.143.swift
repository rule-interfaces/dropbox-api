import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersCommonAccountTypeBusiness: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.UsersCommonAccountTypeBusiness.Tag

        public init() {
            self.tag = .business
        }

        private init(tag: Dropbox.UsersCommonAccountTypeBusiness.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.UsersCommonAccountTypeBusiness.Tag {
    public var description: String { rawValue }
}

extension Dropbox.UsersCommonAccountTypeBusiness {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case business
    }
}
