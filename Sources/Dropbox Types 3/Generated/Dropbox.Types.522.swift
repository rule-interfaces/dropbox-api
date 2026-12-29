import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberSuggest: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberSuggest.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberSuggest
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberSuggest.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberSuggest.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberSuggest {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSuggest = "member_suggest"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberTransferAccountContents: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberTransferAccountContents.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberTransferAccountContents
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberTransferAccountContents.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberTransferAccountContents.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberTransferAccountContents {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberTransferAccountContents = "member_transfer_account_contents"
    }
}
