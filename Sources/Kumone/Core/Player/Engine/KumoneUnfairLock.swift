import os

/// Small state lock backed by `os_unfair_lock`, which is available on iOS 10+.
/// This keeps the render-thread mirrors lock-based without requiring
/// OSAllocatedUnfairLock (iOS 16+).
///
/// The protected state is only accessed inside `withLock`. The lock is
/// deliberately non-recursive; callers must not re-enter this instance.
final class KumoneUnfairLock<State>: @unchecked Sendable {
    private var lock = os_unfair_lock_s()
    private var state: State

    init(initialState: State) {
        state = initialState
    }

    @inline(__always)
    func withLock<Result>(_ body: (inout State) throws -> Result) rethrows -> Result {
        os_unfair_lock_lock(&lock)
        defer { os_unfair_lock_unlock(&lock) }
        return try body(&state)
    }
}
