import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDropboxPasswordsNewDeviceEnrolledDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDropboxPasswordsNewDeviceEnrolledDetails.Tag
        public var isFirstDevice: Bool
        public var platform: String

        public init(isFirstDevice: Bool, platform: String) {
            self.isFirstDevice = isFirstDevice
            self.platform = platform
            self.tag = .dropboxPasswordsNewDeviceEnrolledDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDropboxPasswordsNewDeviceEnrolledDetails.Tag, isFirstDevice: Bool, platform: String) {
            self.tag = tag
            self.isFirstDevice = isFirstDevice
            self.platform = platform
        }
    }
}

extension Dropbox.TeamLogEventDetailsDropboxPasswordsNewDeviceEnrolledDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDropboxPasswordsNewDeviceEnrolledDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dropboxPasswordsNewDeviceEnrolledDetails = "dropbox_passwords_new_device_enrolled_details"
    }
}
