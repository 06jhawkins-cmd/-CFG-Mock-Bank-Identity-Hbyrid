# CFG Hybrid Cloud Identity Infrastructure Repository

I built a hybrid identity lab for a fictional bank, connecting my on-premises Active Directory environment to Okta, securing access with Zero Trust policies, and automating the employee identity lifecycle using PowerShell.

**Key results:**
- **3,052 users scanned, 3,051 new users imported and 4 new groups** through the Okta AD Agent.
- Configured role-based MFA and network-based conditional access for bank tellers.
- Automated Joiner-Mover-Leaver (JML) workflows, including RBAC, access revocation and SSO offboarding verification.

## Tools & Technologies

| Tool | Purpose |
| --- | --- |
| Windows Server / Active Directory | On-premises identity management, OUs and security groups |
| PowerShell | User provisioning, group management, auditing and offboarding |
| Okta / Okta AD Agent | Hybrid directory synchronization and cloud identity management |
| Okta Verify FastPass / Network Zones | MFA and conditional access policies |
| SAML 2.0 / OAuth | SSO verification and token revocation |

## Table of Contents

1. [Weekend 1: Okta Cloud Directory Federation](#weekend-1-okta-cloud-directory-federation)
2. [Weekend 2: Hybrid Zero Trust & Conditional Access MFA](#weekend-2-hybrid-zero-trust--conditional-access-mfa)
3. [Joiner-Mover-Leaver (JML) Lifecycle Automation](#joiner-mover-leaver-jml-lifecycle-automation)
   - [Joiner](#part-1-joiner)
   - [Mover](#part-2-mover)
   - [Leaver](#part-3-leaver)

---

## Weekend 1: Okta Cloud Directory Federation

**November 6–8, 2026 | Objective:** Setting up the Hybrid Cloud Ingestion Bridge.

- **Agent deployment:** To connect 3,000 bank users from my local server to the cloud securely, I deployed the Okta Active Directory Agent, which uses an outbound HTTPS connection without requiring incoming firewall ports.
- **OU filtering:** I unchecked all default system containers and locked my configuration down to my custom `Bank_Staff` directory and its department OUs to avoid syncing unnecessary system accounts.
- **Pre-sync audit:** I wrote a PowerShell audit script with try/catch error handling to find out how many users I had inside my Active Directory environment. The baseline was **3,052 users**.
- **Result:** A Full Import in Okta registered 3,052 users scanned, 3,051 new users imported and 4 new groups.

**Troubleshooting:** My installer crashed at the 1% mark with a “Failed to configure update client” error. I removed the leftover program files and restarted my computer. After that I was able to successfully install the Okta Agent and verify that the service was running through PowerShell.

![Live Sync Summary Metric Confirmation Inside Okta Console](sunday_1_sync_metrics.png)

![Overcoming Broken System Memory Links to Finish the Agent Installation](friday_1_installation_success.png)

![Isolating Target Organizational Units inside the Okta Setup Wizard](saturday_1_ou_filtering.png)

![Successful Execution of the Defensive Pre-Sync Group Ingestion Audit Tool](saturday_2_presync_audit.png)

![Verifying Live Agent Synchronization Status Inside the Okta Dashboard](saturday_3_agent_operational.png)

![Successful Staging of the Mass Bank Employee Roster Inside Okta Cloud Console](sunday_2_cloud_import_success.png)

---

## Weekend 2: Hybrid Zero Trust & Conditional Access MFA

**November 13–14, 2026 | Objective:** Locking down synced hybrid users with role-based Zero Trust authentication policies and phishing-resistant MFA.

Simply syncing users to the cloud isn't enough. If a hacker phishes a bank teller's password, they shouldn't be able to walk straight into sensitive banking applications.

I built the **Zero Trust - Bank Teller Perimeter** App Sign-In Policy and configured a Network Zone using `203.0.113.0/24` to simulate a trusted bank branch network.

| Priority | Policy rule | Access requirement |
| --- | --- | --- |
| 1 | Block Off-Premises Teller Access | Deny SG-Teller-Team members outside the branch zone |
| 2 | Strict Teller MFA Enforcement | Require Password + Okta Verify FastPass inside the branch zone |

I bound the policy to the Okta Dashboard application so these conditional access rules evaluate user sign-ins.

**Troubleshooting:** My synced Okta groups looked empty because users were staged and my test user was outside the filtered OU. I activated a synced employee, added them to `SG-Teller-Team` on my domain controller, and ran an Incremental Import to sync the group membership.

![Configuring Priority 1 Geofence Block and Priority 2 In-Branch MFA Rules](saturday_2_geofence_rules.png)

![Enabling Priority 1 Strict Teller MFA Enforcement Rule in Okta App Sign-In Policy](friday_2_teller_mfa_policy.png)

![Creating the CFG Bank Branch Perimeter IP Zone in Okta Networks](saturday_2_network_zone.png)

![Binding Okta Dashboard Application to the Zero Trust Bank Teller Policy](saturday_2_app_policy_binding.png)

---

## Joiner-Mover-Leaver (JML) Lifecycle Automation

I simulated the full enterprise identity lifecycle for a mock employee, Chima Anochie, using PowerShell on my domain controller (`CFG-Bank-DC01`) and syncing each change into Okta via the Okta AD Agent.

### Part 1: Joiner

I automated employee onboarding from an HR CSV file (`C:\NewestBankStaff.csv`) into on-premises Active Directory (`cfgmockbank.local`). The CSV file acted as a substitute for a true HR application like Workday or PeopleSoft.

- Used a PowerShell `switch` statement to map departments to their target OUs.
- Verified that the user landed in the correct HR OU with a temporary password forced to reset at first logon.
- Synced and activated the cloud identity in Okta without manual cloud account creation.

**Lessons learned:** Enabling the AD account and matching mail and UPN attributes were important for synchronization. I also resolved a 500 Internal Server Error caused by my Okta tenant's user limit by deleting unused staged users.

![Okta Active User Profile Sourced by Active Directory](images03-okta-active-joiner-profile.png)

![PowerShell HR Onboarding Script](images01-powershell-joiner-script.png)

![ADUC HR Organizational Unit Verification](images02-aduc-hr-ou-verification.png)

### Part 2: Mover

I transitioned Chima Anochie from Human Resources to a Branch Manager role. When employees transfer departments or get promoted, leaving old security group memberships behind accumulates unnecessary access over time.

Using PowerShell with try/catch error handling, I removed his old HR group membership and added him to `SG-Branch-Managers` in one automated workflow.

| Access | Before transfer | After transfer |
| --- | --- | --- |
| CFG Bank Portal (HR) | Granted | Revoked |
| Okta Access Certification Reviews (Branch Managers) | Not assigned | Granted |

**Result:** Verified both group memberships in Okta, enforcing the Principle of Least Privilege through group-based application entitlements (RBAC) and preventing privilege creep.

**Lessons learned:** Group naming conventions and pending import records can affect downstream synchronization.

![Okta SG-Human-Resources Revoked Verification](images10-okta-hr-group-revoked.png)

![PowerShell Add User to HR Security Group](images04-powershell-add-hr-group.png)

![Okta SG-Human-Resources Member Verification](images05-okta-hr-group-member.png)

![Okta CFG Bank Portal App Assignment](images06-okta-hr-app-assignment.png)

![PowerShell Mover Group Swap Script](images07-powershell-mover-group-swap.png)

![Okta SG-Branch-Managers Member Verification](images08-okta-managers-group-member.png)

![Okta Access Certification Reviews App Assignment](images09-okta-managers-app-assignment.png)

### Part 3: Leaver

Rather than taking the common shortcut of simply disabling an Active Directory account and assuming access is cut off, I configured a live **SAML 2.0 Single Sign-On (SSO)** session first and verified the assertion in the Okta System Log.

I then tested the full offboarding sequence:

1. **Account disablement:** Disabled the AD account using `Disable-ADAccount`.
2. **Group removal:** Removed the user from `SG-Branch-Managers` using `Remove-ADGroupMember`.
3. **Downstream deprovisioning:** Ran an Incremental Import in Okta, verified the profile was deactivated and all assigned apps were removed.
4. **Session and token revocation:** Used Clear User Sessions in Okta to revoke active sessions and OAuth tokens.

**Result:** Attempting to sign back into the Okta Dashboard failed with “Unable to sign in.”

**Key takeaway:** Simply disabling an Active Directory account is not enough to guarantee immediate cloud access revocation. Existing SSO sessions and tokens must also be addressed. Application-side sessions may require separate revocation.

![Okta SSO Login Blocked Verification](images17-okta-sso-login-blocked.png)

![SAML 2.0 Enabled App Assignment](images11-saml-app-assignment.png)

![Okta System Log SAML 2.0 Assertion Verification](images12-okta-syslog-saml-assertion.png)

![PowerShell Leaver Offboarding Script](images14-powershell-leaver-script.png)

![Okta Incremental Import User Removed](images15-okta-import-user-removed.png)

![Okta User Profile Deactivated and Apps Revoked](images16-okta-user-deactivated-profile.png)

![Okta Clear User Sessions and Revoke Tokens](images13-okta-clear-user-sessions.png)
