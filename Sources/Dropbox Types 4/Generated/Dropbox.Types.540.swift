import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharingLinkPolicyDefaultNoOne: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharingLinkPolicyDefaultNoOne.Tag

        public init() {
            self.tag = .defaultNoOne
        }

        private init(tag: Dropbox.TeamLogSharingLinkPolicyDefaultNoOne.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharingLinkPolicyDefaultNoOne.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharingLinkPolicyDefaultNoOne {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultNoOne = "default_no_one"
    }
}
