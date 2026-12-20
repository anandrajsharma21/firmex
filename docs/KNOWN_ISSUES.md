# Known issues

- GST workflows support domestic taxable goods. Portal submission, acknowledgments, statutory invoice amendments, GST return filing and ITC eligibility decisions remain open.
- The accounting reports cover the supported manual journals and operational reports. Full reconciliation across modules, period closing and automated general-ledger postings remain open.
- Payroll records are a register. Payroll disbursement and finance reconciliation remain open.
- Workspace archival, account deletion and a full workspace backup and restore remain open.
- The local demo uses synthetic email authentication. Hosted OAuth and release operations require external setup and separate verification.
- Platform builds and signed-in walkthroughs vary by host. Runner source alone is insufficient to establish platform support.

- Signed-in Android emulator, Windows and Chrome smoke tests cover 15 routes. Full workflow, role and responsive coverage, live OAuth and physical Android testing remain open.
- Most business modules are still missing or partial. See MASTER_TASKS.
- A verified staging environment, production signing identity and store details are pending.
- Cold-start offline workspace access and Windows Firebase thread warnings need device verification.
- GST calculations and export requirements need current official verification before release.

- Finance history searches and filters up to 500 recent entries. Reconciliation and period aggregates remain open.
- Windows uses the callable HTTPS protocol because the installed FlutterFire Functions plugin has no Windows registration. A Windows device smoke test is pending.
- Invitation codes are shared manually. Email delivery, revocation and cleanup of expired and resolved invitations remain open.
- Account deletion, Storage rules and App Check are release gates.

- The local Windows build emitted linker warning LNK4078. Existing diagnostic files contained no matching Firebase thread warning or ProviderDisposedException. Runtime behavior still needs a device reproduction and smoke test.
- Tax and invoice compliance require implementation and review against the rules currently applicable to the business and transaction. The privacy and store drafts are separate from a compliance decision.

The installed Windows Firestore plugin posts snapshot events to the platform thread. The installed Firebase Auth plugin's native auth-state listener calls its event sink directly. This source difference narrows runtime investigation to the Auth event channel if the warning reproduces. A build pass alone cannot identify the emitting callback or confirm a fix.
