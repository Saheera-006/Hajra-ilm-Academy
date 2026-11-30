# Update notes
- Added admin manual student creation with offline fee recording, password policy, student ID and welcome email attempt. Test enrollment records zero simulated payment. Password must be shared securely, not emailed.
- Added automatic default Test Batch on admin batch listing, restart control and transactional reset. Reset refuses batches with Razorpay records or non-test payment/enrollment history. Reset closes registration; reopen manually. Existing one-open-batch policy remains.
- Test Batch checkout uses simulated payment even when Razorpay is configured; real batches cannot use demo checkout. New batch counters and reset counters start at zero. Existing counters are preserved.
- Existing source and migrations retained. No production database operations were performed.
- Existing frontend Node tests: 7 passed. Maven unavailable; backend compilation, full frontend build, database integration, email and live payment tests not verified. Test in a disposable database before production deployment.
- Other previously discussed enhancements (including automatic subscription renewals and comprehensive multilingual audit) are not newly implemented in this patch.
