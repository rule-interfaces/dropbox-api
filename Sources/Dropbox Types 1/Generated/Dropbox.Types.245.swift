import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommonRootInfoUser: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.CommonRootInfoUser.Tag
        public var homeNamespaceId: String
        public var rootNamespaceId: String
        public var homePath: String?

        public init(homeNamespaceId: String, rootNamespaceId: String, homePath: String? = nil) {
            self.homeNamespaceId = homeNamespaceId
            self.rootNamespaceId = rootNamespaceId
            self.homePath = homePath
            self.tag = .user
        }

        private init(tag: Dropbox.CommonRootInfoUser.Tag, homeNamespaceId: String, rootNamespaceId: String, homePath: String?) {
            self.tag = tag
            self.homeNamespaceId = homeNamespaceId
            self.rootNamespaceId = rootNamespaceId
            self.homePath = homePath
        }
    }
}

extension Dropbox.CommonRootInfoUser.Tag {
    public var description: String { rawValue }
}

extension Dropbox.CommonRootInfoUser {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
