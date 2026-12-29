import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberChangeName: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberChangeName.Tag

        public init() {
            self.tag = .memberChangeName
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberChangeName.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberChangeName.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberChangeName {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeName = "member_change_name"
    }
}
