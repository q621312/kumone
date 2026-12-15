import Foundation
import Testing
@testable import KumoneCore

@Suite("Audio source duration validator tests")
struct AudioSourceDurationValidatorTests {
    @Test func rejectsPreviewFragments() {
        #expect(AudioSourceDurationValidator.isLikelyPreview(
            expectedDurationMS: 240_000,
            actualDurationSeconds: 30
        ))
        #expect(AudioSourceDurationValidator.isLikelyPreview(
            expectedDurationMS: 180_000,
            actualDurationSeconds: 90
        ))
    }

    @Test func acceptsFullLengthAndSmallMetadataDifferences() {
        #expect(!AudioSourceDurationValidator.isLikelyPreview(
            expectedDurationMS: 240_000,
            actualDurationSeconds: 220
        ))
        #expect(!AudioSourceDurationValidator.isLikelyPreview(
            expectedDurationMS: 240_000,
            actualDurationSeconds: 180
        ))
    }

    @Test func ignoresUnknownOrInvalidDurations() {
        #expect(!AudioSourceDurationValidator.isLikelyPreview(
            expectedDurationMS: 0,
            actualDurationSeconds: 30
        ))
        #expect(!AudioSourceDurationValidator.isLikelyPreview(
            expectedDurationMS: 240_000,
            actualDurationSeconds: .nan
        ))
        #expect(!AudioSourceDurationValidator.isLikelyPreview(
            expectedDurationMS: 240_000,
            actualDurationSeconds: 0
        ))
    }
}
