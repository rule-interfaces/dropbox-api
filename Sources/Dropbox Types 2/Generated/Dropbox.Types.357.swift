import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberDeleteProfilePhotoDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberDeleteProfilePhotoDetails.Tag

        public init() {
            self.tag = .memberDeleteProfilePhotoDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberDeleteProfilePhotoDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberDeleteProfilePhotoDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberDeleteProfilePhotoDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberDeleteProfilePhotoDetails = "member_delete_profile_photo_details"
    }
}
