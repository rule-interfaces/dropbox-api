public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamReportsDevicesActive: Hashable, Sendable, JSON.Coded {
        public var android: [UInt64?]
        public var ios: [UInt64?]
        public var linux: [UInt64?]
        public var macos: [UInt64?]
        public var other: [UInt64?]
        public var total: [UInt64?]
        public var windows: [UInt64?]

        public init(android: [UInt64?], ios: [UInt64?], linux: [UInt64?], macos: [UInt64?], other: [UInt64?], total: [UInt64?], windows: [UInt64?]) {
            self.android = android
            self.ios = ios
            self.linux = linux
            self.macos = macos
            self.other = other
            self.total = total
            self.windows = windows
        }
    }
}
