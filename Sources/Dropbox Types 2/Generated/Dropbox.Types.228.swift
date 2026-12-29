import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDeviceApprovalsChangeDesktopPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeDesktopPolicy.Tag

        public init() {
            self.tag = .deviceApprovalsChangeDesktopPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeDesktopPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeDesktopPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeDesktopPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsChangeDesktopPolicy = "device_approvals_change_desktop_policy"
    }
}
