public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPathLogInfo: Hashable, Sendable, JSON.Coded {
        public var namespaceRelative: Dropbox.TeamLogNamespaceRelativePathLogInfo
        public var contextual: String?

        public init(namespaceRelative: Dropbox.TeamLogNamespaceRelativePathLogInfo, contextual: String? = nil) {
            self.namespaceRelative = namespaceRelative
            self.contextual = contextual
        }
    }
}
