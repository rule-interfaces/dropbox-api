import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAiThirdPartySharingDropboxBasePolicyAdminsOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyAdminsOnly.Tag

        public init() {
            self.tag = .adminsOnly
        }

        private init(tag: Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyAdminsOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyAdminsOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyAdminsOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminsOnly = "admins_only"
    }
}
