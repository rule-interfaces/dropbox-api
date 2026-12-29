import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommonRootInfoTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.CommonRootInfoTeam.Tag
        public var homeNamespaceId: String
        public var rootNamespaceId: String
        public var homePath: String

        public init(homeNamespaceId: String, rootNamespaceId: String, homePath: String) {
            self.homeNamespaceId = homeNamespaceId
            self.rootNamespaceId = rootNamespaceId
            self.homePath = homePath
            self.tag = .team
        }

        private init(tag: Dropbox.CommonRootInfoTeam.Tag, homeNamespaceId: String, rootNamespaceId: String, homePath: String) {
            self.tag = tag
            self.homeNamespaceId = homeNamespaceId
            self.rootNamespaceId = rootNamespaceId
            self.homePath = homePath
        }
    }
}

extension Dropbox.CommonRootInfoTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.CommonRootInfoTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}
