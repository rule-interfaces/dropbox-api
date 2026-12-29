import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberSetProfilePhotoDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberSetProfilePhotoDetails.Tag

        public init() {
            self.tag = .memberSetProfilePhotoDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberSetProfilePhotoDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberSetProfilePhotoDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberSetProfilePhotoDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSetProfilePhotoDetails = "member_set_profile_photo_details"
    }
}
