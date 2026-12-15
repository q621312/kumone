import Dispatch
import Testing
@testable import KumoneCore

@Suite(.serialized)
struct KumoneUnfairLockTests {
    @Test func protectsConcurrentReadModifyWrite() {
        let lock = KumoneUnfairLock(initialState: 0)
        DispatchQueue.concurrentPerform(iterations: 2_000) { _ in
            lock.withLock { $0 += 1 }
        }
        #expect(lock.withLock { $0 } == 2_000)
    }

    @Test func returnsClosureResultAndPersistsMutation() {
        let lock = KumoneUnfairLock(initialState: 4)
        let result = lock.withLock { value -> Int in
            value *= 3
            return value + 2
        }
        #expect(result == 14)
        #expect(lock.withLock { $0 } == 12)
    }
}
