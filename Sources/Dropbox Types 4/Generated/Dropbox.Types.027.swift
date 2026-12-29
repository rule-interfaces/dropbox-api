import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProductRemovedFromMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProductRemovedFromMember.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .productRemovedFromMember
        }

        private init(tag: Dropbox.TeamLogEventTypeProductRemovedFromMember.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProductRemovedFromMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProductRemovedFromMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productRemovedFromMember = "product_removed_from_member"
    }
}
