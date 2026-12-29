import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberChangeStatus: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberChangeStatus.Tag

        public init() {
            self.tag = .memberChangeStatus
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberChangeStatus.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberChangeStatus.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberChangeStatus {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeStatus = "member_change_status"
    }
}
