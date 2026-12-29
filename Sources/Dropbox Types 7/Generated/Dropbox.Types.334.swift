public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDurationLogInfo: Hashable, Sendable, JSON.Coded {
        public var amount: UInt64
        public var unit: Dropbox.TeamLogTimeUnit

        public init(amount: UInt64, unit: Dropbox.TeamLogTimeUnit) {
            self.amount = amount
            self.unit = unit
        }
    }
}
