import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSfInviteGroupDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSfInviteGroupDetails.Tag
        public var targetAssetIndex: UInt64

        public init(targetAssetIndex: UInt64) {
            self.targetAssetIndex = targetAssetIndex
            self.tag = .sfInviteGroupDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSfInviteGroupDetails.Tag, targetAssetIndex: UInt64) {
            self.tag = tag
            self.targetAssetIndex = targetAssetIndex
        }
    }
}

extension Dropbox.TeamLogEventDetailsSfInviteGroupDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSfInviteGroupDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfInviteGroupDetails = "sf_invite_group_details"
    }
}
