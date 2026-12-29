import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRevokeLinkedAppErrorAppNotFound: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamRevokeLinkedAppErrorAppNotFound.Tag

        public init() {
            self.tag = .appNotFound
        }

        private init(tag: Dropbox.TeamRevokeLinkedAppErrorAppNotFound.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamRevokeLinkedAppErrorAppNotFound.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamRevokeLinkedAppErrorAppNotFound {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appNotFound = "app_not_found"
    }
}
