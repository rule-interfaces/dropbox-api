import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseAddMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseAddMember.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseAddMember
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseAddMember.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseAddMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseAddMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseAddMember = "showcase_add_member"
    }
}
