CFG Hybrid Cloud Identity Infrastructure Repository

A hybrid identity lab for a fictional bank: on-premises Active Directory with 3,000+ mock employees, synced to Okta, protected with role-based sign-in policies, and managed with PowerShell joiner/mover/leaver automation.

Tools: Windows Server, Active Directory, PowerShell, Okta (AD Agent, SAML 2.0, authentication policies, network zones)

Key finding: disabling an Active Directory account does not end a live cloud SSO session. Active Okta sessions and tokens have to be revoked as well.

Contents

Weekend 1: Okta Cloud Directory Federation (agent install, OU filtering, full import)
Weekend 2: Hybrid Zero Trust and Conditional Access MFA (MFA policy, network zone)
Joiner-Mover-Leaver (JML) Lifecycle Automation (Joiner, Mover, Leaver)

Screenshots for each section are in the "Screenshots" dropdowns. The most important one is shown in the open.

Weekend 1: Okta Cloud Directory Federation

Dates: Friday, November 6 to Sunday, November 8, 2026
Objective: Project #1 — Setting up the Hybrid Cloud Ingestion Bridge. Build a secure connection between my on-premises Windows Server and my Okta Developer Cloud tenant, then sync 3,000 mock bank users.

Phase 1: Outbound Tunneling & Agent Deployment

Why: To connect 3,000 bank users from my local server to the cloud securely, I cannot open dangerous incoming firewall ports. I deployed the Okta Active Directory Agent, a background service that creates a safe, one-way outbound tunnel up to my cloud admin panel without exposing my server to the open internet.
Troubleshooting: The installer crashed at the 1% mark with a "Failed to configure update client" error. I wiped the leftover program files folder remnants and restarted my computer. After that I was able to successfully install the Okta Agent, and a PowerShell audit confirmed the service was running.

Phase 2: Organizational Unit (OU) Filtering & Pre-Sync Audit

Why: By default, an Active Directory database is packed with hundreds of built-in computer background files and system service accounts. If I sync the whole server blindly, these junk system profiles will clutter my cloud dashboard and break compliance tracking.
What I did: I unchecked all default system containers and locked my configuration down to my custom Bank_Staff directory and its operational department sub-drawers, so my cloud registry stays restricted to real human bank employees. The Agent Monitors dashboard showed a clean Operational status on version 3.23.0.
Pre-check: I wrote a PowerShell audit script, wrapped in try/catch, to count the users in my Active Directory environment before syncing. Baseline: 3,052 users (51 teller accounts created first, plus 3,000 mock employees, plus 1 additional account).

Phase 3: Full Directory Ingestion

I ran a Full Import from the directory integrations hub in Okta. The agent read the filtered paths on my domain controller and pushed the profiles up over the secure outbound HTTPS connection.
Result: 3,052 users scanned, 3,051 new users imported, and 4 new groups, closely matching my local pre-sync count.

Live Sync Summary Metric Confirmation Inside Okta Console

<details> <summary>Screenshots</summary>

Overcoming Broken System Memory Links to Finish the Agent Installation Isolating Target Organizational Units inside the Okta Setup Wizard Successful Execution of the Defensive Pre-Sync Group Ingestion Audit Tool Verifying Live Agent Synchronization Status Inside the Okta Dashboard Successful Staging of the Mass Bank Employee Roster Inside Okta Cloud Console

</details>
Weekend 2: Hybrid Zero Trust and Conditional Access MFA

Dates: Friday, November 13 to Saturday, November 14, 2026
Objective: Project #2 — Locking down synced hybrid users with role-based Zero Trust authentication policies, Network Zone geofencing, and phishing-resistant Multi-Factor Authentication (MFA).

Phase 1: Group Sync Resolution & App Sign-In Policy

Why: Simply syncing users to the cloud isn't enough. If a hacker phishes a bank teller's password, they shouldn't be able to walk straight into sensitive banking applications, but heavy security prompts on every low-risk app ruin the Single Sign-On (SSO) experience.
What I did: I built a targeted App Sign In policy in Okta, Zero Trust - Bank Teller Perimeter, that evaluates sessions top-to-bottom. A Priority 1 rule (Strict Teller MFA Enforcement) targets SG-Teller-Team and requires Password + Okta Verify FastPass only when tellers access protected apps.
Troubleshooting: My synced Okta groups looked empty because Okta does not assign group memberships to Staged users, and my test user teller3 lived outside my filtered OU=Bank_Staff scope. I activated a synced employee profile (employee944), added them to SG-Teller-Team on my domain controller, and ran an Incremental Import to sync the group membership cleanly.

Phase 2: Network Zone Geofencing

Why: MFA alone proves who is logging in, but it doesn't prove where they are standing. A hacker with a stolen password could still spam a teller's phone with MFA prompts from outside the bank.
What I did: I built a Network Zone (CFG Bank Branch Perimeter) for the trusted branch IP range (203.0.113.0/24) and layered it into the policy. Priority 1 (Block Off-Premises Teller Access) denies SG-Teller-Team members connecting from outside the zone, and Priority 2 (Strict Teller MFA Enforcement) requires Password + Okta Verify FastPass inside the branch. I bound the policy to the Okta Dashboard application so the rules evaluate live sign-ins.

Configuring Priority 1 Geofence Block and Priority 2 In-Branch MFA Rules

<details> <summary>Screenshots</summary>

Enabling Priority 1 Strict Teller MFA Enforcement Rule in Okta App Sign-In Policy Creating the CFG Bank Branch Perimeter IP Zone in Okta Networks Binding Okta Dashboard Application to the Zero Trust Bank Teller Policy

</details>
Joiner-Mover-Leaver (JML) Lifecycle Automation

I took one test user, Chima Anochie (canochie@cfgmockbank.local), through a full identity lifecycle with PowerShell on my domain controller (CFG-Bank-DC01), syncing each change into Okta through the Okta AD Agent.

Part 1: Joiner
What I did: I automated onboarding from an HR CSV file (C:\NewestBankStaff.csv) into on-premises Active Directory (cfgmockbank.local). A PowerShell switch statement maps each HR department (Branch Operations, Management, Accounting, Human Resources) to its target OU, which eliminates human error and places each user in their specific department. An Okta import then provisioned the account as Profile sourced by Active Directory, with no manual admin entry.
Why it matters: In hybrid enterprise environments, IAM teams never create cloud accounts one by one in Okta. Identities originate from HR data (usually via PeopleSoft or Workday), get provisioned into Active Directory first, and flow downstream. In my lab, the CSV file acted as a substitute for a true HR application.
Lessons learned: Users created with PowerShell must be enabled with Enable-ADAccount, otherwise they will not reflect in Okta. Also, Okta threw a 500 Internal Server Error because my free tenant had hit its user ceiling from my earlier bulk test import. Deleting unused Staged users freed up the slots.

Okta Active User Profile Sourced by Active Directory

<details> <summary>Screenshots</summary>

PowerShell HR Onboarding Script ADUC HR Organizational Unit Verification

</details>
Part 2: Mover
What I did: I moved Chima from Human Resources to a Branch Manager role. A PowerShell script with try/catch blocks removed him from SG Human Resources and added him to SG-Branch-Managers in one workflow. After an Okta import, he appeared in SG-Branch-Managers with access to Okta Access Certification Reviews and was removed from SG-Human-Resources (Showing 0 of 0), which also revoked his CFG Bank Portal access. (The baseline HR group assignment truly should have been part of the Joiner section, but I had conflicting responsibilities in my life so I forgot.)
Why it matters: When employees transfer, leaving old group memberships behind accumulates unnecessary access over time. Automating both the removal of old access and the addition of new access enforces the Principle of Least Privilege. Okta apps are bound to AD-synced security groups (RBAC), so changing group membership in Active Directory updates cloud access downstream.
Lessons learned: Naming conventions matter for sync. Avoid spaces in group names (SG-Human-Resources, not SG Human Resources).

Okta SG-Human-Resources Revoked Verification

<details> <summary>Screenshots</summary>

PowerShell Add User to HR Security Group Okta SG-Human-Resources Member Verification Okta CFG Bank Portal App Assignment PowerShell Mover Group Swap Script Okta SG-Branch-Managers Member Verification Okta Access Certification Reviews App Assignment

</details>
Part 3: Leaver
What I did: Rather than taking the common shortcut of simply disabling an Active Directory account and assuming access is cut off, I configured a live SAML 2.0 Single Sign-On (SSO) session first, signed in as the user, and verified a live SAML assertion in the Okta System Log. Then I tested the full offboarding sequence:
Account disablement: Disable-ADAccount so delegated authentication fails.
Group stripping: removed SG-Branch-Managers with Remove-ADGroupMember, so no lingering permissions remain if the account is ever re-enabled.
Downstream sync: an Okta incremental import (1 users removed, 1 existing groups updated) flipped the profile to Deactivated and removed all apps.
Session and token revocation: Clear User Sessions in Okta revoked active sessions and OAuth tokens, simulating an urgent termination where cloud sessions can't wait for a scheduled sync.
Result: Signing back in as the user failed with "Unable to sign in," confirming access was revoked in both Active Directory and cloud SSO.
Why it matters: A user with an active SSO session or valid OAuth/OIDC refresh tokens can keep accessing cloud resources after their directory account is disabled, until the tokens expire or the next sync runs.

Okta SSO Login Blocked Verification

<details> <summary>Screenshots</summary>

SAML 2.0 Enabled App Assignment Okta System Log SAML 2.0 Assertion Verification PowerShell Leaver Offboarding Script Okta Incremental Import User Removed Okta User Profile Deactivated and Apps Revoked Okta Clear User Sessions and Revoke Tokens

</details>
