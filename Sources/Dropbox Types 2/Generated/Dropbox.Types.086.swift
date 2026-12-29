import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDropboxPasswordsNewDeviceEnrolled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDropboxPasswordsNewDeviceEnrolled.Tag

        public init() {
            self.tag = .dropboxPasswordsNewDeviceEnrolled
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDropboxPasswordsNewDeviceEnrolled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDropboxPasswordsNewDeviceEnrolled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDropboxPasswordsNewDeviceEnrolled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dropboxPasswordsNewDeviceEnrolled = "dropbox_passwords_new_device_enrolled"
    }
}
