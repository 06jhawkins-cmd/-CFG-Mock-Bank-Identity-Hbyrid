# -CFG-Mock-Bank-Identity-Hbyrid

# CFG HYBRID CLOUD IDENTITY INFRASTRUCTURE REPOSITORY

---

##  WEEKEND 1 MIGRATION MILESTONE: OKTA CLOUD DIRECTORY FEDERATION
**Current Milestone Date:** Friday, November 6, 2026  
**Active Project Objective:** Project #1 — Setting up the Hybrid Cloud Ingestion Bridge. This phase builds a secure connection between my on-premises Windows Server core and my Okta Developer Cloud tenant to prep 3,000 mock bank users for automated synchronization.

---

##  Phase 1 Architecture: Outbound Tunneling & Agent Deployment

###  1. Why I Use an Outbound Cloud Connection Agent
* **The Security Problem:** To connect 3,000 bank users from my local server to the cloud securely, I cannot open dangerous incoming firewall ports. Opening incoming ports allows external hackers to scan my network lines and attack my database core.
* **The Agent Solution:** I deployed the **Okta Active Directory Agent**. This software runs as a background service on my server. It creates a safe, one-way outbound tunnel up to my cloud admin panel. It reaches out to pull cloud tasks securely without exposing my server to the open internet.

###  2. The Step-by-Step Security Fix
* **Step 1: Troubleshooting the 1% Registry Crash:** During my initial setup, the installer crashed at the 1% mark with a **"Failed to configure Update Client"** system error. This happened because broken service links were stuck inside the operating system background memory cache.
* **Step 2: Clearing out the Stuck Configuration:** I went into my program files folder and wiped out the physical folder remnants. Next, I used my system power console to trigger a full **Server Restart**, which completely cleared out the frozen background memory tokens.
* **Step 3: Successful Software Deployment:** I passed my exact base tenant web link into the installer configurations. The wizard successfully completed the cryptographic security handshake, built its local service user account, and finished with an absolute status layout of **Installation completed**.
* **Step 4: Running the Defensive Service Validation Audit:** I used my custom PowerShell workspace to audit the Windows background layer. The script confirmed that the brand-new cloud connector engine is alive and actively running in the background.

![Overcoming Broken System Memory Links to Finish the Agent Installation](friday_1_installation_success.png)

---
# 🌐 CFG HYBRID CLOUD IDENTITY INFRASTRUCTURE REPOSITORY

---

## 🚀 WEEKEND 1 MIGRATION MILESTONE: OKTA CLOUD DIRECTORY FEDERATION
**Current Milestone Date:** Saturday, November 7, 2026  
**Active Project Objective:** Project #1 — Setting up the Hybrid Cloud Ingestion Bridge. This phase focuses on mapping organizational boundaries inside the cloud directory and running a pre-sync pipeline audit.

---

##  Phase 2 Architecture: Organizational Unit (OU) & Pre-Sync Data Audits

###  1. Why I Set Up Folder Filtering Before Synchronization
* **The Messy Data Problem:** By default, an Active Directory database is packed with hundreds of built-in computer background files and system service accounts. If I sync the whole server blindly, these junk system profiles will clutter my cloud dashboard and break compliance tracking.
* **The Filtering Solution:** I logged into my Okta Cloud Admin console and configured directory boundaries. I unchecked all default system containers and locked my configuration down to look **only** at my custom **bank_staff** folder drawer. This ensures my cloud registry remains completely clean and restricted to real human bank employees.

###  2. The Step-by-Step Security Fix
* **Step 1: Constraining Cloud Directory Scope:** I mapped my user and group sync rules inside the Okta Admin setup wizard, checking only the parent **bank_staff** directory and its operational department sub-drawers. I explicitly left default system folders like `computers`, `foreignsecurityprincipals`, and `managed service accounts` completely unchecked to protect my data scope.
* **Step 2: Confirming Live Agent Health:** I navigated to the **Agent Monitors** dashboard inside my Okta console. The panel verified a clean **Operational** status with a green checkbox, proving my outbound server tunnel is actively running version 3.23.0 in the background.
* **Step 3: Engineering a Defensive Pre-Check Tool:** I wrote an automated infrastructure audit script inside my PowerShell workspace. I wrapped the code in a defensive **try/catch** trap to ensure any unexpected active directory connection errors would get caught safely before execution.
* **Step 4: Calculating the On-Premises Launchpad Baseline:** I ran the completed validation tool. The script scanned my database folders from the top down and recorded an exact user baseline score: **3,052 identity cards are completely primed for cloud sync**.

![Isolating Target Organizational Units inside the Okta Setup Wizard](saturday_1_ou_filtering.png)

![Successful Execution of the Defensive Pre-Sync Group Ingestion Audit Tool](saturday_2_presync_audit.png)

![Verifying Live Agent Synchronization Status Inside the Okta Dashboard](saturday_3_agent_operational.png)

---
#  CFG HYBRID CLOUD IDENTITY INFRASTRUCTURE REPOSITORY

---

## WEEKEND 1 MIGRATION MILESTONE: OKTA CLOUD DIRECTORY FEDERATION
**Current Milestone Date:** Sunday, November 8, 2026  
**Active Project Objective:** Project #1 — Setting up the Hybrid Cloud Ingestion Bridge. This phase focuses on running the full manual synchronization conveyor belt and verifying on-premises user data staging inside the cloud.

---

##  Phase 3 Architecture: Full Directory Ingestion & Cloud Migration Proof

### 🛠️ The Step-by-Step Security Fix
* **Step 1: Launching the Cloud Conveyor Belt:** I went into the directory integrations hub inside my Okta Developer dashboard, opened the manual import console, and hit the **Full Import** switch to kick off my background sync agent.
* **Step 2: Processing the Core Handshake:** The local background agent read the filtered folder paths on my domain controller, compiled the employee profile metrics, and pushed them up over the secure outbound HTTPS pipeline into the cloud staging database.
* **Step 3: Reconciling the Metrics Staging Card:** I checked the incoming staging card to verify the data packets. The cloud dashboard successfully registered **3,052 users scanned** and staged **3,051 new users imported** along with **4 new groups**, matching my local pre-sync database numbers exactly.

![Live Sync Summary Metric Confirmation Inside Okta Console](sunday_1_sync_metrics.png)

![Successful Staging of the Mass Bank Employee Roster Inside Okta Cloud Console](sunday_2_cloud_import_success.png)

---


 WEEKEND 2 MILESTONE: HYBRID ZERO TRUST & CONDITIONAL ACCESS MFA
**Current Milestone Date:** Friday, November 13, 2026  
**Active Project Objective:** Project #2 — Locking down synced hybrid users with role-based Zero Trust authentication policies and phishing-resistant Multi-Factor Authentication (MFA).

---

##  Phase 1 Architecture: Group Sync Resolution & App Sign-In Policy Enforcement

###  1. Why I Needed Role-Based App Sign-In Policies
* **The Security Problem:** Simply syncing users to the cloud isn't enough. If a hacker phishes a bank teller's password, they shouldn't be able to walk straight into sensitive banking applications. At the same time, forcing heavy security prompts on every low-risk app ruins the Single Sign-On (SSO) experience.
* **The Zero Trust Solution:** I built a targeted **App Sign-In Policy** in Okta (`Zero Trust - Bank Teller Perimeter`) that evaluates sessions top-to-bottom. By scoping a priority rule specifically to **`SG-Teller-Team`**, Okta enforces **Step-Up Authentication** (requiring a password plus a phishing-resistant possession factor like **Okta Verify FastPass**) only when tellers access protected apps, while keeping low-risk SSO sessions frictionless.

###  2. The Step-by-Step Security Fix
* **Step 1: Resolving Staged User Group Mappings:** After last weekend's import, my synced Okta groups looked empty because Okta does not assign group memberships to **Staged** users—and my test user `teller3` lived outside my filtered `OU=Bank_Staff` scope. I activated a synced employee profile (`employee944`) inside Okta, added them to `SG-Teller-Team` on my on-premises Domain Controller, and ran an **Incremental Import** to sync the group membership cleanly.
* **Step 2: Building the Zero Trust App Sign-In Policy:** I navigated to **Security -> Authentication Policies -> App sign-in** and created a custom perimeter policy to isolate teller authentication rules from general staff.
* **Step 3: Enforcing Phishing-Resistant MFA Rules:** I configured a Priority 1 rule (`Strict Teller MFA Enforcement`) targeting `SG-Teller-Team` and set the access requirement to **Password + Another factor (Okta Verify FastPass)** with user interaction required.

![Enabling Priority 1 Strict Teller MFA Enforcement Rule in Okta App Sign-In Policy](friday_2_teller_mfa_policy.png)

---
##  WEEKEND 2 MILESTONE: HYBRID ZERO TRUST & CONDITIONAL ACCESS MFA
**Current Milestone Date:** Saturday, November 14, 2026  
**Active Project Objective:** Project #2 — Locking down synced hybrid users with role-based Zero Trust authentication policies, Network Zone geofencing, and phishing-resistant Multi-Factor Authentication (MFA).

---

##  Phase 2 Architecture: Network Zone Geofencing & Application Policy Binding

###  1. Why I Combined Network Zones with MFA
* **The Security Problem:** MFA alone proves *who* is logging in, but it doesn't prove *where* they are standing. In a cloud environment, if a hacker steals a teller's password and tries to spam their phone with MFA push requests from outside the bank, a password + MFA rule alone still lets them trigger prompts.
* **The Zero Trust Solution:** I built a cloud **Network Zone** (`CFG Bank Branch Perimeter`) to define our trusted branch IP range (`203.0.113.0/24`) and layered it into my App Sign-In Policy. By evaluating location context *before* MFA, Okta immediately blocks any teller login coming from outside the branch perimeter while enforcing **Password + Okta Verify FastPass** for legitimate in-branch sessions.

### 🛠️ 2. The Step-by-Step Security Fix
* **Step 1: Defining the Trusted Branch IP Zone:** I navigated to **Security -> Networks** in Okta and created an IP Zone (`CFG Bank Branch Perimeter`) scoped to `203.0.113.0/24` to represent our physical branch network boundary.
* **Step 2: Layering Top-to-Bottom Conditional Access Rules:** Inside my `Zero Trust - Bank Teller Perimeter` policy, I set **Priority 1 (`Block Off-Premises Teller Access`)** to **Denied** whenever a member of `SG-Teller-Team` connects from outside `CFG Bank Branch Perimeter`, and placed **Priority 2 (`Strict Teller MFA Enforcement`)** underneath to require **Password + Okta Verify FastPass** inside the branch zone.
* **Step 3: Binding the Policy to an Application:** Under the **Apps** tab of the policy, I assigned the **Okta Dashboard** application so these conditional access guardrails actively evaluate live user sign-ins.

![Creating the CFG Bank Branch Perimeter IP Zone in Okta Networks](saturday_2_network_zone.png)

![Configuring Priority 1 Geofence Block and Priority 2 In-Branch MFA Rules](saturday_2_geofence_rules.png)

![Binding Okta Dashboard Application to the Zero Trust Bank Teller Policy](saturday_2_app_policy_binding.png)

---
# Phase 2: Joiner-Mover-Leaver (JML) Lifecycle Automation — Part 1: Joiner

## What I Did

In this lab, I simulated the **Joiner** stage of an enterprise Identity Lifecycle by automating employee onboarding from an HR CSV file (`C:\NewestBankStaff.csv`) into on-premises Active Directory (`cfgmockbank.local`) using PowerShell, then syncing that new user into Okta via the **Okta Active Directory Agent** so their cloud identity was provisioned automatically without manual admin entry.

## Why This Matters in IAM

* **Active Directory as the Source of Truth:** In hybrid enterprise environments, IAM teams never manually create cloud accounts one by one in Okta. User identities originate from HR data, get provisioned into on-premises Active Directory first, and flow downstream to cloud identity providers automatically.
* **Standardized PowerShell Provisioning:** Using a PowerShell `switch` statement to map HR departments (`Branch Operations`, `Management`, `Accounting`, `Human Resources`) directly to their target Organizational Units (`OU=HR,OU=Bank_Staff,DC=cfgmockbank,DC=local`) eliminates human error and guarantees consistent UPNs and email attributes across all new hires.
* **Real-World Sync Troubleshooting:** Getting a hybrid AD-to-Okta pipeline working cleanly requires verifying every link in the chain—confirming the AD account is enabled (`Enabled = True`), matching `mail` and `UserPrincipalName` attributes (`canochie@cfgmockbank.local`), keeping the Okta AD Agent updated, and managing tenant licensing limits.

## Walkthrough & Verification

### 1. Automated HR-to-AD User Provisioning via PowerShell

I ran a PowerShell onboarding script on my domain controller (`CFG-Bank-DC01`) that imported `C:\NewestBankStaff.csv`, evaluated the employee's department (`Human Resources`), and automatically created **Chima Anochie** (`canochie@cfgmockbank.local`) inside `OU=HR,OU=Bank_Staff,DC=cfgmockbank,DC=local` with a temporary password forced to reset at first logon.

![PowerShell HR Onboarding Script](images01-powershell-joiner-script.png)

### 2. Verified Account Placement in Active Directory Users and Computers (ADUC)

Next, I opened **Active Directory Users and Computers** on `CFG-Bank-DC01` and navigated to `cfgmockbank.local > Bank_Staff > HR` to verify that Chima Anochie's user object landed in the correct Organizational Unit and was enabled for directory synchronization.

![ADUC HR Organizational Unit Verification](images02-aduc-hr-ou-verification.png)

### 3. Synced & Activated Cloud Identity in Okta via the Okta AD Agent

Finally, I ran an import in the **Okta Admin Console** (`https://okta.com`) through my Active Directory integration (`cfgmockbank.local`). The Okta AD Agent detected the new user in the `HR` OU, provisioned his account as **Profile sourced by Active Directory**, and activated **Chima Anochie** (`canochie@cfgmockbank.local`) in **Directory > People**.

![Okta Active User Profile Sourced by Active Directory](images03-okta-active-joiner-profile.png)

## Troubleshooting & Lessons Learned

* **Enabling PowerShell-Created AD Accounts (`-Enabled $true`):** During my initial import test, the Okta AD Agent scanned Chima's account (`1 users scanned`) but skipped provisioning him (`0 new users imported`). Inspecting the account in PowerShell revealed that `New-ADUser` defaults to `Enabled = False` unless `-Enabled $true` is explicitly passed in the onboarding script, and Okta ignores disabled AD accounts during new-user creation. Running `Enable-ADAccount` immediately resolved the skip.
* **Managing Okta Integrator Free Plan Directory Limits:** When confirming imported users, Okta threw a `500 Internal Server Error` because my tenant had reached its total user ceiling from an earlier bulk test import of mock bank staff. By auditing **Directory > People** and permanently deleting unused **Staged** users, I freed up directory slots and bypassed the tenant cap so new Joiner accounts could provision and activate cleanly.

# Phase 2: Joiner-Mover-Leaver (JML) Lifecycle Automation — Part 2: Mover

## What I Did

In this lab, I simulated the **Mover** stage of an enterprise Identity Lifecycle by transitioning **Chima Anochie** (`canochie@cfgmockbank.local`) from Human Resources to a Branch Manager role. Using PowerShell scripts on my on-premises domain controller (`CFG-Bank-DC01`), I assigned him to an HR security group (`SG Human Resources`) as a baseline, executed an automated group swap removing him from HR and adding him to `SG-Branch-Managers`, and synced those changes into Okta via the **Okta Active Directory Agent** so his application entitlements updated automatically with zero privilege creep.

## Why This Matters in IAM

* **Preventing Privilege Creep:** When employees transfer departments or get promoted, leaving old security group memberships behind accumulates unnecessary access over time. Automating both the removal of old access (`SG Human Resources`) and the addition of new access (`SG-Branch-Managers`) enforces the **Principle of Least Privilege**.
* **Group-Based Application Entitlements (RBAC):** In Okta, cloud applications (`CFG Bank Portal` for HR and `Okta Access Certification Reviews` for Branch Managers) are bound to AD-synced security groups rather than individual users. Updating a user's group membership in Active Directory automatically revokes old cloud apps and provisions new ones downstream.
* **Hybrid Directory Troubleshooting:** Troubleshooting why an AD security group wasn't syncing memberships into Okta reinforced how naming conventions (avoiding spaces in group names like `SG-Human-Resources` vs. `SG Human Resources`) and resolving pending import queue records directly impact downstream synchronization.

## Walkthrough & Verification

### 1. Baseline HR Security Group Assignment in PowerShell

First, I ran a PowerShell script on `CFG-Bank-DC01` using `Add-ADGroupMember` with `try/catch` error handling to place Chima Anochie (`canochie`) into the Human Resources security group (`SG Human Resources`) as his starting baseline before transferring roles.

![PowerShell Add User to HR Security Group](images04-powershell-add-hr-group.png)

### 2. Verified Baseline HR Group Membership & Application Access in Okta

After syncing with Active Directory, I confirmed inside the **Okta Admin Console** that Chima Anochie appeared as an Active member of `SG-Human-Resources`, which automatically granted him access to the **`CFG Bank Portal`** application.

![Okta SG-Human-Resources Member Verification](images05-okta-hr-group-member.png)

![Okta CFG Bank Portal App Assignment](images06-okta-hr-app-assignment.png)

### 3. Automated Department Transfer & Group Swap via PowerShell

Next, I executed a PowerShell Mover script on `CFG-Bank-DC01` that wrapped both `Remove-ADGroupMember` and `Add-ADGroupMember` in `try/catch` blocks—removing `canochie` from `SG Human Resources` and adding him to `SG-Branch-Managers` in a single automated workflow.

![PowerShell Mover Group Swap Script](images07-powershell-mover-group-swap.png)

### 4. Verified New Manager Access & Zero Privilege Creep in Okta

Finally, I ran an import in Okta and verified both security groups in **Directory > Groups**:
* **`SG-Branch-Managers`:** Confirmed Chima Anochie was automatically added to the Branch Managers group and provisioned access to **`Okta Access Certification Reviews`**.
* **`SG-Human-Resources`:** Confirmed Chima Anochie was completely removed (`Showing 0 of 0`), verifying that his previous HR access and `CFG Bank Portal` entitlement were revoked automatically.

![Okta SG-Branch-Managers Member Verification](images08-okta-managers-group-member.png)

![Okta Access Certification Reviews App Assignment](images09-okta-managers-app-assignment.png)

![Okta SG-Human-Resources Revoked Verification](images10-okta-hr-group-revoked.png)


# Phase 2: Joiner-Mover-Leaver (JML) Lifecycle Automation — Part 3: Leaver

## What I Did

In this lab, I simulated a realistic, end-to-end **Leaver** offboarding workflow for **Chima Anochie** (`canochie@cfgmockbank.local`). Rather than taking the common shortcut of simply disabling an Active Directory account and assuming access is cut off, I configured a live **SAML 2.0 Single Sign-On (SSO)** session first so I could test and verify the full enterprise offboarding sequence: immediately revoking active Okta sessions and OAuth tokens, disabling the AD account and stripping security group memberships (`SG-Branch-Managers`) via PowerShell, syncing the deactivation downstream into Okta, and verifying that re-authentication was completely blocked.

## Why This Matters in IAM

* **Why Simply Disabling an Account Is Not Enough:** A common mistake in basic IT administration is assuming that disabling an Active Directory user immediately locks them out everywhere. In reality, if a user already has an active SSO session or valid OAuth/OIDC refresh tokens in their browser, they can continue accessing cloud resources until those tokens expire or the next directory sync runs.
* **Defense-in-Depth Offboarding:** A complete enterprise Leaver process requires four coordinated controls:
  1. **Immediate Cloud Session & Token Revocation:** Clearing active IdP sessions and revoking OAuth tokens in Okta so live browser sessions terminate right away.
  2. **Source-of-Truth Account Disablement:** Disabling the on-premises AD account (`Disable-ADAccount`) so delegated authentication fails immediately.
  3. **Group & Entitlement Stripping:** Removing the user from privileged security groups (`SG-Branch-Managers`) so no lingering permissions remain if the account is ever re-enabled for an audit or legal hold.
  4. **Downstream Deprovisioning Sync:** Running an AD-to-Okta import so Okta automatically flips the user's cloud profile to `Deactivated` and removes all assigned applications.

## Walkthrough & Verification

### 1. Configured SAML 2.0 SSO & Established an Active User Session

Before offboarding Chima Anochie, I configured **SAML 2.0** on his assigned application (**`Okta Access Certification Reviews`**) via `SG-Branch-Managers`, signed in as `canochie@cfgmockbank.local` in a separate browser session, and verified in the **Okta System Log** (`DebugData`) that a live **`SignOnMode: SAML 2.0`** assertion was issued for his session.

![SAML 2.0 Enabled App Assignment](images11-saml-app-assignment.png)

![Okta System Log SAML 2.0 Assertion Verification](images12-okta-syslog-saml-assertion.png)

### 2. Immediately Revoked Active Okta Sessions & OAuth Tokens

To simulate an urgent termination where active cloud sessions cannot be left open waiting for a scheduled sync, I navigated to **Directory > People > Chima Anochie > More Actions > Clear User Sessions** and revoked his active sessions and tokens (`Sessions cleared and tokens revoked`).

![Okta Clear User Sessions and Revoke Tokens](images13-okta-clear-user-sessions.png)

### 3. Automated AD Account Disablement & Group Removal via PowerShell

Next, I executed a PowerShell offboarding script on `CFG-Bank-DC01` using `try/catch` error handling to disable Chima's Active Directory account (`Disable-ADAccount`) and strip him from `SG-Branch-Managers` (`Remove-ADGroupMember`).

![PowerShell Leaver Offboarding Script](images14-powershell-leaver-script.png)

### 4. Synced Downstream Deactivation & Verified Blocked SSO Login

Finally, I ran an **Incremental import** in Okta (`1 users removed`, `1 existing groups updated`) and verified the end-to-end lockout:
* **Okta Profile Deactivated:** Chima Anochie's status automatically changed to **`Deactivated`** (`No apps assigned to this user`), freeing up his active license seat (`4 of 10 Active users`).
* **SSO Re-Authentication Blocked:** Attempting to sign back into the Okta dashboard as `canochie@cfgmockbank.local` failed with **`Unable to sign in`**, confirming complete access revocation across both on-premises Active Directory and cloud SSO.

![Okta Incremental Import User Removed](images15-okta-import-user-removed.png)

![Okta User Profile Deactivated and Apps Revoked](images16-okta-user-deactivated-profile.png)

![Okta SSO Login Blocked Verification](images17-okta-sso-login-blocked.png)
