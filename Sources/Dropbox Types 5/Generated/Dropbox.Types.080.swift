import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamUserSelectorArgExternalId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamUserSelectorArgExternalId.Tag
        public var externalId: String?

        public init(externalId: String? = nil) {
            self.externalId = externalId
            self.tag = .externalId
        }

        private init(tag: Dropbox.TeamUserSelectorArgExternalId.Tag, externalId: String?) {
            self.tag = tag
            self.externalId = externalId
        }
    }
}

extension Dropbox.TeamUserSelectorArgExternalId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamUserSelectorArgExternalId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalId = "external_id"
    }
}
