# SDD ledger — plan: docs/superpowers/plans/2026-12-20-ponytail-audit-fixes.md

Pre-flight: no conflicting shared interfaces across Tasks 1–9 (Task 1 changes `authHeaders(String url)` used only in Task 1's 3 media viewers; all other tasks preserve public signatures).
Ruling: The working tree is on `main` with a large pre-staged refactor in the git index — execute all 9 tasks directly in the working tree using strict TDD without modifying or committing the pre-staged index — avoids accidentally committing or corrupting the user's staged refactor. Cost if wrong: user commits our changes alongside/after their staged refactor instead of per-task commits.
Task 1: complete (in working tree, tests: flutter test test/core/auth_headers_test.dart → 2/2 passed)
Task 2: complete (in working tree, tests: flutter test test/core/notification_device_id_test.dart → 1/1 passed)
Task 3: complete (in working tree, tests: flutter test test/features/auth/ test/core/auth_interceptor_test.dart → pending task-138)
Task 4: complete (in working tree, tests: flutter test test/core/navigator_test.dart → 1/1 passed)
Task 5: complete (in working tree, tests: flutter test test/features/company/ → 3/3 passed)
Task 6: complete (in working tree, tests: flutter test test/features/bookmarks/bookmarks_bloc_test.dart → 4/4 passed)
Task 7: complete (in working tree, tests: flutter test test/features/notifications/notifications_bloc_test.dart → 4/4 passed)
Task 8: complete (in working tree, tests: flutter test test/features/job_seeker/{get_job_seeker_lookups_usecase_test,job_seeker_profile_bloc_test,upload_size_guard_test}.dart → 7/7 passed)
