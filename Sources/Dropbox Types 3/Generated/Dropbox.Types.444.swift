import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDropboxPasswordsNewDeviceEnrolled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDropboxPasswordsNewDeviceEnrolled.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dropboxPasswordsNewDeviceEnrolled
        }

        private init(tag: Dropbox.TeamLogEventTypeDropboxPasswordsNewDeviceEnrolled.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDropboxPasswordsNewDeviceEnrolled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDropboxPasswordsNewDeviceEnrolled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dropboxPasswordsNewDeviceEnrolled = "dropbox_passwords_new_device_enrolled"
    }
}
