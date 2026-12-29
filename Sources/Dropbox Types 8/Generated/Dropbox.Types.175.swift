import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogActorLogInfoAdmin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogActorLogInfoAdmin.Tag
        public var admin: Dropbox.TeamLogUserLogInfo

        public init(admin: Dropbox.TeamLogUserLogInfo) {
            self.admin = admin
            self.tag = .admin
        }

        private init(tag: Dropbox.TeamLogActorLogInfoAdmin.Tag, admin: Dropbox.TeamLogUserLogInfo) {
            self.tag = tag
            self.admin = admin
        }
    }
}

extension Dropbox.TeamLogActorLogInfoAdmin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogActorLogInfoAdmin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case admin
    }
}
