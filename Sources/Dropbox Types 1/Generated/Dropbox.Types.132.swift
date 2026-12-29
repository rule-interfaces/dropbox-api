import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamAdminTierSupportAdmin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamAdminTierSupportAdmin.Tag

        public init() {
            self.tag = .supportAdmin
        }

        private init(tag: Dropbox.TeamAdminTierSupportAdmin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamAdminTierSupportAdmin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamAdminTierSupportAdmin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case supportAdmin = "support_admin"
    }
}
