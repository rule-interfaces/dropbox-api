import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRevokeDeviceSessionErrorDeviceSessionNotFound: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamRevokeDeviceSessionErrorDeviceSessionNotFound.Tag

        public init() {
            self.tag = .deviceSessionNotFound
        }

        private init(tag: Dropbox.TeamRevokeDeviceSessionErrorDeviceSessionNotFound.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamRevokeDeviceSessionErrorDeviceSessionNotFound.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamRevokeDeviceSessionErrorDeviceSessionNotFound {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceSessionNotFound = "device_session_not_found"
    }
}
