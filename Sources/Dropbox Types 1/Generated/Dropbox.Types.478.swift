import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkAudienceDisallowedReasonUserAccountType: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkAudienceDisallowedReasonUserAccountType.Tag

        public init() {
            self.tag = .userAccountType
        }

        private init(tag: Dropbox.SharingLinkAudienceDisallowedReasonUserAccountType.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkAudienceDisallowedReasonUserAccountType.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkAudienceDisallowedReasonUserAccountType {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userAccountType = "user_account_type"
    }
}
