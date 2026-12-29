import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberAddName: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberAddName.Tag

        public init() {
            self.tag = .memberAddName
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberAddName.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberAddName.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberAddName {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberAddName = "member_add_name"
    }
}
