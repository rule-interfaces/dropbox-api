import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogNamespaceRelativePathLogInfo: Hashable, Sendable, JSON.Coded {
        public var isSharedNamespace: Bool?
        public var nsId: String?
        public var relativePath: String?

        public init(isSharedNamespace: Bool? = nil, nsId: String? = nil, relativePath: String? = nil) {
            self.isSharedNamespace = isSharedNamespace
            self.nsId = nsId
            self.relativePath = relativePath
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTrustedNonTeamMemberTypeEnterpriseAdmin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTrustedNonTeamMemberTypeEnterpriseAdmin.Tag

        public init() {
            self.tag = .enterpriseAdmin
        }

        private init(tag: Dropbox.TeamLogTrustedNonTeamMemberTypeEnterpriseAdmin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTrustedNonTeamMemberTypeEnterpriseAdmin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTrustedNonTeamMemberTypeEnterpriseAdmin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enterpriseAdmin = "enterprise_admin"
    }
}
