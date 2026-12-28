# CFG Hybrid Cloud Identity Infrastructure Repository

I built a hybrid identity lab for a fictional bank, connecting my on-premises Active Directory environment to Okta, securing access with Zero Trust policies, and automating the employee identity lifecycle using PowerShell.

**Key results:**
- 3,052 users scanned, 3,051 new users imported and 4 new groups through the Okta AD Agent.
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

## PowerShell Skill Development

During my on-premises Active Directory project, I relied on AI assistance to learn PowerShell scripting. By the time I started this hybrid identity project, I had begun writing my own scripts for directory auditing, user provisioning, group membership changes and offboarding. This helped me move from understanding existing scripts to writing and troubleshooting my own IAM automation.

## Table of Contents

1. [Weekend 1: Okta Cloud Directory Federation](#weekend-1-okta-cloud-directory-federation)
2. [Weekend 2: Hybrid Zero Trust & Conditional Access MFA](#weekend-2-hybrid-zero-trust--conditional-access-mfa)
3. [Okta Joiner-Mover-Leaver (JML) Lifecycle Automation](#joiner-mover-leaver-jml-lifecycle-automation)
   - [Joiner](#part-1-joiner)
   - [Mover](#part-2-mover)
   - [Leaver](#part-3-leaver)
4. -  [Okta REST API Integration and PowerShell Automation](#lab-okta-rest-api-integration-and-powershell-automation)
5. [Microsoft Entra ID - JML Lifecycle Automation](#microsoft-entra-id---jml-lifecycle-automation)
   - [Entra ID Joiner](#entra-id-joiner)
   -  [Entra ID Mover](#entra-id-mover)
---  [Entra ID Leaver](#entra-id-leaver)

## Weekend 1: Okta Cloud Directory Federation

**November 6–8, 2026 | Objective:** Setting up the Hybrid Cloud Ingestion Bridge.

### 1. Agent Deployment

To connect 3,000 bank users from my local server to the cloud securely, I deployed the Okta Active Directory Agent, which uses an outbound HTTPS connection without requiring incoming firewall ports.

**Troubleshooting:** My installer crashed at the 1% mark with a “Failed to configure update client” error. I removed the leftover program files and restarted my computer. After that I was able to successfully install the Okta Agent and verify that the service was running through PowerShell.

![Overcoming Broken System Memory Links to Finish the Agent Installation](friday_1_installation_success.png)

### 2. OU Filtering & Pre-Sync Audit

I unchecked all default system containers and locked my configuration down to my custom Bank_Staff directory and its department OUs to avoid syncing unnecessary system accounts.

![Isolating Target Organizational Units inside the Okta Setup Wizard](saturday_1_ou_filtering.png)

I wrote a PowerShell audit script with try/catch error handling to find out how many users I had inside my Active Directory environment. The baseline was 3,052 users.

![Successful Execution of the Defensive Pre-Sync Group Ingestion Audit Tool](saturday_2_presync_audit.png)

I verified the agent was operational in the Okta dashboard.

![Verifying Live Agent Synchronization Status Inside the Okta Dashboard](saturday_3_agent_operational.png)

### 3. Full Directory Ingestion

A Full Import in Okta registered 3,052 users scanned, 3,051 new users imported and 4 new groups.

![Live Sync Summary Metric Confirmation Inside Okta Console](sunday_1_sync_metrics.png)

![Successful Staging of the Mass Bank Employee Roster Inside Okta Cloud Console](sunday_2_cloud_import_success.png)

---

## Weekend 2: Hybrid Zero Trust & Conditional Access MFA

**November 13–14, 2026 | Objective:** Locking down synced hybrid users with role-based Zero Trust authentication policies and phishing-resistant MFA.

Simply syncing users to the cloud isn't enough. If a hacker phishes a bank teller's password, they shouldn't be able to walk straight into sensitive banking applications.

### 1. Group Sync Resolution & MFA Policy

**Troubleshooting:** My synced Okta groups looked empty because users were staged and my test user was outside the filtered OU. I activated a synced employee, added them to SG-Teller-Team on my domain controller, and ran an Incremental Import to sync the group membership.

I built the Zero Trust - Bank Teller Perimeter App Sign-In Policy to require Password + Okta Verify FastPass for tellers accessing protected apps.

![Enabling Priority 1 Strict Teller MFA Enforcement Rule in Okta App Sign-In Policy](friday_2_teller_mfa_policy.png)

### 2. Network Zone Geofencing

I configured a Network Zone using 203.0.113.0/24 to simulate a trusted bank branch network.

![Creating the CFG Bank Branch Perimeter IP Zone in Okta Networks](saturday_2_network_zone.png)

I layered the following rules into my policy:

| Priority | Policy rule | Access requirement |
| --- | --- | --- |
| 1 | Block Off-Premises Teller Access | Deny SG-Teller-Team members outside the branch zone |
| 2 | Strict Teller MFA Enforcement | Require Password + Okta Verify FastPass inside the branch zone |

![Configuring Priority 1 Geofence Block and Priority 2 In-Branch MFA Rules](saturday_2_geofence_rules.png)

I bound the policy to the Okta Dashboard application so these conditional access rules evaluate user sign-ins.

![Binding Okta Dashboard Application to the Zero Trust Bank Teller Policy](saturday_2_app_policy_binding.png)

---

## Joiner-Mover-Leaver (JML) Lifecycle Automation

I simulated the full enterprise identity lifecycle for a mock employee, Chima Anochie, using PowerShell on my domain controller (CFG-Bank-DC01) and syncing each change into Okta via the Okta AD Agent.

### Part 1: Joiner

I automated employee onboarding from an HR CSV file (C:\NewestBankStaff.csv) into on-premises Active Directory (cfgmockbank.local). The CSV file acted as a substitute for a true HR application like Workday or PeopleSoft.

#### 1. Automated HR-to-AD Provisioning

I used a PowerShell switch statement to map departments to their target OUs.

![PowerShell HR Onboarding Script](images01-powershell-joiner-script.png)

#### 2. Active Directory Verification

I verified that the user landed in the correct HR OU with a temporary password forced to reset at first logon.

![ADUC HR Organizational Unit Verification](images02-aduc-hr-ou-verification.png)

#### 3. Okta Cloud Identity Activation

I synced and activated the cloud identity in Okta without manual cloud account creation.

![Okta Active User Profile Sourced by Active Directory](images03-okta-active-joiner-profile.png)

**Lessons learned:** Enabling the AD account and matching mail and UPN attributes were important for synchronization. I also resolved a 500 Internal Server Error caused by my Okta tenant's user limit by deleting unused staged users.

### Part 2: Mover

I transitioned Chima Anochie from Human Resources to a Branch Manager role. When employees transfer departments or get promoted, leaving old security group memberships behind accumulates unnecessary access over time.

#### 1. Baseline HR Group Assignment

I assigned Chima to the HR security group using PowerShell.

![PowerShell Add User to HR Security Group](images04-powershell-add-hr-group.png)

#### 2. Verify HR Group Membership & Application Access

After syncing with Active Directory, I verified his HR group membership and inherited CFG Bank Portal access in Okta.

![Okta SG-Human-Resources Member Verification](images05-okta-hr-group-member.png)

![Okta CFG Bank Portal App Assignment](images06-okta-hr-app-assignment.png)

#### 3. Automated Department Transfer

Using PowerShell with try/catch error handling, I removed his old HR group membership and added him to SG-Branch-Managers in one automated workflow.

![PowerShell Mover Group Swap Script](images07-powershell-mover-group-swap.png)

#### 4. Verify New Access & Revoke Old Access

I verified his new Branch Managers group membership and access to Okta Access Certification Reviews.

![Okta SG-Branch-Managers Member Verification](images08-okta-managers-group-member.png)

![Okta Access Certification Reviews App Assignment](images09-okta-managers-app-assignment.png)

I then verified that his previous HR group membership was removed.

![Okta SG-Human-Resources Revoked Verification](images10-okta-hr-group-revoked.png)

| Access | Before transfer | After transfer |
| --- | --- | --- |
| CFG Bank Portal (HR) | Granted | Revoked |
| Okta Access Certification Reviews (Branch Managers) | Not assigned | Granted |

**Result:** Verified both group memberships in Okta, enforcing the Principle of Least Privilege through group-based application entitlements (RBAC) and preventing privilege creep.

**Lessons learned:** Group naming conventions and pending import records can affect downstream synchronization.

### Part 3: Leaver

Rather than taking the common shortcut of simply disabling an Active Directory account and assuming access is cut off, I configured a live SAML 2.0 Single Sign-On (SSO) session first.

#### 1. Establish an Active SAML SSO Session

I verified the application assignment and the SAML assertion in the Okta System Log.

![SAML 2.0 Enabled App Assignment](images11-saml-app-assignment.png)

![Okta System Log SAML 2.0 Assertion Verification](images12-okta-syslog-saml-assertion.png)

#### 2. AD Account Disablement & Group Removal

I disabled the AD account using Disable-ADAccount and removed the user from SG-Branch-Managers using Remove-ADGroupMember.

![PowerShell Leaver Offboarding Script](images14-powershell-leaver-script.png)

#### 3. Downstream Deprovisioning & Login Verification

I ran an Incremental Import in Okta and verified the profile was deactivated and all assigned apps were removed.

![Okta Incremental Import User Removed](images15-okta-import-user-removed.png)

![Okta User Profile Deactivated and Apps Revoked](images16-okta-user-deactivated-profile.png)

Attempting to sign back into the Okta Dashboard failed with “Unable to sign in.”

![Okta SSO Login Blocked Verification](images17-okta-sso-login-blocked.png)

#### 4. Session & Token Revocation

I used Clear User Sessions in Okta to revoke active sessions and OAuth tokens.

![Okta Clear User Sessions and Revoke Tokens](images13-okta-clear-user-sessions.png)

**Key takeaway:** Simply disabling an Active Directory account is not enough to guarantee immediate cloud access revocation. Existing SSO sessions and tokens must also be addressed. Application-side sessions may require separate revocation.



## **Lab: Okta REST API Integration and PowerShell Automation**

**Date: December 11, 2026**

The goal of this lab was to communicate directly with Okta through its REST API using PowerShell. I independently wrote scripts to retrieve user information, filter accounts based on their lifecycle status, and handle API request errors without manually searching through the Okta Admin Console.

### **1. Creating an Okta API Token**

- Created an SSWS API token in the Okta Admin Console.
- Named the token PowerShell Lab.
- Stored the API token in an environment variable instead of hardcoding it into my scripts.
- Used Super Admin permissions for testing within my lab environment.

![Okta API Token Creation](VirtualBox_CFG-Bank-DC01_11_12_2026_19_52_54.png)

### **2. Retrieving an Individual User Through the REST API**

- Wrote a PowerShell script using Invoke-RestMethod to send an HTTP GET request to the Okta Users API.
- Configured the authorization and accept headers to authenticate the request and receive JSON data.
- Retrieved the account information of a specific employee using their login.
- Successfully returned the user's account status, profile attributes, unique ID and lifecycle information.
- Implemented try/catch error handling to identify failed API requests.

![Individual User API Request](VirtualBox_CFG-Bank-DC01_11_12_2026_20_01_35.png)

### **3. Identifying Users Based on Account Status**

- Modified the API endpoint to retrieve a collection of Okta users instead of an individual account.
- Used a foreach loop to iterate through the returned users.
- Implemented if and elseif statements to identify ACTIVE and STAGED accounts.
- Displayed active accounts in green and staged accounts in yellow.
- Successfully retrieved and classified accounts based on their lifecycle status.

![User Status Automation Script](VirtualBox_CFG-Bank-DC01_11_12_2026_20_08_55.png)

![Staged Account Results](VirtualBox_CFG-Bank-DC01_11_12_2026_20_09_04.png)

![Active Account Results](VirtualBox_CFG-Bank-DC01_11_12_2026_20_09_16.png)

### **4. Filtering Staged Accounts Using Where-Object**

- Wrote another PowerShell script using Where-Object to filter the API response.
- Retrieved only accounts with a STAGED lifecycle status from the returned collection.
- Used a foreach loop to display the filtered accounts in red.
- Demonstrated how account filtering can support identity auditing and lifecycle monitoring.

![Staged Account Filtering](VirtualBox_CFG-Bank-DC01_11_12_2026_20_33_48.png)

### **Key Takeaways**

- Established direct communication between PowerShell and the Okta REST API.
- Practiced API token authentication and credential handling.
- Independently wrote PowerShell scripts using HTTP GET requests, foreach loops, conditional statements and Where-Object filtering.
- Developed a better understanding of how IAM teams can retrieve and audit cloud identities programmatically.
- Implemented error handling to troubleshoot unsuccessful API requests.

### **Security Considerations and Future Improvements**

The API token used Super Admin privileges for lab testing. In a production environment, I would follow the principle of least privilege and use appropriately scoped credentials.

I also plan to implement API pagination, CSV reporting and API write operations to expand my IAM automation capabilities.



## **Lab: Okta API Pagination and Group Access Auditing**

**Date: December 12, 2026**

Building on my previous REST API lab, I incorporated pagination into my PowerShell scripts and shifted my focus toward group and application access auditing.

### **1. Upgrading to PowerShell 7**

- Upgraded from PowerShell 5.1 to PowerShell 7 to simplify HTTP response header retrieval.
- Transitioned to Visual Studio Code for scripting.

### **2. Implementing API Pagination**

- Retrieved the Link header to identify the next-page URL.
- Used a while loop, regular expressions and an array to collect results across API responses.
- Configured the loop to terminate when no additional pages were available.

### **3. Auditing Okta Groups**

- Wrote a PowerShell script to communicate with the Okta Groups API.
- Retrieved group names, group types, creation dates and last updated timestamps.
- Displayed results using color-coded output.

![Okta Groups API](VirtualBox_CFG-Bank-DC01_12_12_2026_22_08_22.png)

![Group Audit Results](VirtualBox_CFG-Bank-DC01_12_12_2026_22_08_34.png)

### **4. Auditing Group-Based Application Assignments**

- Used group IDs to retrieve assigned applications through the Okta REST API.
- Successfully audited all 9 groups in my lab environment.
- Identified assigned applications, application statuses and groups with no application assignments.

![Group Application Audit](VirtualBox_CFG-Bank-DC01_12_12_2026_22_54_36.png)

![Application Assignments](VirtualBox_CFG-Bank-DC01_12_12_2026_22_55_02.png)

![Application Status Results](VirtualBox_CFG-Bank-DC01_12_12_2026_22_55_12.png)

![Final Audit Results](VirtualBox_CFG-Bank-DC01_12_12_2026_22_55_19.png)

### **Key Takeaways**

- Implemented API pagination to support larger identity environments.
- Automated group and application access auditing using PowerShell.
- Strengthened my understanding of REST APIs and access governance.


## **Lab: Hybrid Identity Integration with Microsoft Entra ID**

**Date: December 18, 2026**

I extended my existing CFG Mock Bank infrastructure into Microsoft Entra ID using Entra Connect Sync, establishing a multi-platform hybrid identity environment across Active Directory, Okta and Entra ID.

### **1. Entra Connect Installation**

- Installed Entra Connect Sync on Windows Server 2022.
- Configured Password Hash Synchronization (PHS) for cloud authentication using existing AD credentials.

![Password Hash Synchronization](VirtualBox_CFG-Bank-DC01_18_12_2026_21_47_16.png)

### **2. Directory Connector Configuration**

- Connected my on-premises AD forest to Microsoft Entra ID.
- Troubleshot administrator authentication and domain credential errors.
- Configured a dedicated AD connector account.

![Directory Configuration](VirtualBox_CFG-Bank-DC01_18_12_2026_22_04_06.png)

### **3. UPN Mapping and Synchronization Scope**

- Configured an alternative UPN suffix while preserving existing Okta identity mappings.
- Implemented OU filtering to synchronize the Bank_Staff OU.

![UPN Mapping](VirtualBox_CFG-Bank-DC01_18_12_2026_22_10_11.png)

![OU Filtering](VirtualBox_CFG-Bank-DC01_18_12_2026_22_10_02.png)

### **4. Identity Matching and Source Anchor**

- Configured mS-DS-ConsistencyGuid as the source anchor for persistent identity matching.
- Enabled synchronization for all eligible users and devices within the selected scope.

![Source Anchor](VirtualBox_CFG-Bank-DC01_18_12_2026_22_12_58.png)

![Synchronization Filtering](VirtualBox_CFG-Bank-DC01_18_12_2026_22_13_32.png)

### **5. Initial Directory Synchronization**

- Enabled automatic directory synchronization.
- Monitored the initial synchronization cycle using Synchronization Service Manager.
- Successfully imported 3,068 on-premises directory objects.

![Configuration Complete](VirtualBox_CFG-Bank-DC01_18_12_2026_22_19_47.png)

![Synchronization Monitoring](VirtualBox_CFG-Bank-DC01_18_12_2026_22_21_36.png)

### **6. User and Security Group Validation**

- Verified synchronized employee accounts and five bank security groups in Entra ID.
- Confirmed a total of 3,062 users across synchronized and cloud-only identities.

![Synchronized Users](VirtualBox_CFG-Bank-DC01_18_12_2026_22_34_31.png)

![Synchronized Security Groups](VirtualBox_CFG-Bank-DC01_18_12_2026_22_34_40.png)

### **7. Password Hash Synchronization Validation**

- Troubleshot an initial employee authentication failure.
- Validated PHS using a synchronized Teller account's existing AD password.
- Confirmed successful primary authentication and an additional authentication registration prompt.

![Hybrid Authentication Validation](VirtualBox_CFG-Bank-DC01_18_12_2026_22_52_31.png)





## **Microsoft Entra ID - JML Lifecycle Automation**

### **Entra ID Joiner**

**Date: December 25, 2026**

I automated the onboarding process for a new retail bank teller within my existing CFG Mock Bank hybrid identity environment, from initial account creation in Active Directory to cloud identity synchronization and group-based application assignment in Microsoft Entra ID.

### **1. Employee CSV File Creation**

- Created a CSV file containing the new employee's first name, last name, SamAccountName, job title and department.
- Used PowerShell to generate and export the employee data for automated onboarding.

![Employee CSV Creation](VirtualBox_CFG-Bank-DC01_25_12_2026_21_49_43.png)

### **2. PowerShell Onboarding Automation**

- Imported the employee CSV file into my existing PowerShell onboarding script.
- Modified my script to include department and job title attributes during account creation.
- Used a switch statement to determine the appropriate organizational unit based on the employee's department.
- Implemented automatic security group assignment using Add-ADGroupMember.
- Used try/catch error handling to manage provisioning errors.
- Successfully provisioned the new employee in the Tellers OU and assigned the account to SG-Teller-Team.

![PowerShell Onboarding Automation](VirtualBox_CFG-Bank-DC01_25_12_2026_22_20_03.png)

### **3. Active Directory Account Validation**

- Verified that the new employee account was successfully created in on-premises Active Directory.
- Reviewed the employee's account properties to confirm successful provisioning.

![Active Directory Account Validation](VirtualBox_CFG-Bank-DC01_25_12_2026_23_22_08.png)

### **4. Hybrid Identity Synchronization**

- Imported the ADSync module using Windows PowerShell 5.1.
- Manually initiated a delta synchronization cycle using Entra Connect Sync.
- Successfully triggered incremental synchronization of directory changes from Active Directory to Microsoft Entra ID.

![Delta Synchronization](VirtualBox_CFG-Bank-DC01_25_12_2026_22_31_22.png)

### **5. Cloud Identity and Security Group Validation**

- Verified that the newly provisioned employee account appeared in Microsoft Entra ID.
- Confirmed that the employee's SG-Teller-Team membership was synchronized from on-premises Active Directory.
- Validated the propagation of the employee's identity and security group membership across the hybrid environment.

![Synchronized Employee Account](VirtualBox_CFG-Bank-DC01_25_12_2026_22_32_50.png)

![Synchronized Security Group Membership](VirtualBox_CFG-Bank-DC01_25_12_2026_22_33_13.png)

### **6. Group-Based Application Assignment**

- Added Salesforce as an enterprise application in Microsoft Entra ID.
- Assigned SG-Teller-Team to the Salesforce enterprise application with the Standard Platform User role.
- Demonstrated how security group membership can be used to manage application assignments through Role-Based Access Control (RBAC).
- Established the foundation for automated application access during employee onboarding.



![Salesforce Group-Based Application Assignment](VirtualBox_CFG-Bank-DC01_25_12_2026_23_15_02.png)




### **Entra ID Mover**

**Date: December 26, 2026**

I simulated an employee promotion from a Retail Bank Teller to a Branch Manager within my existing CFG Mock Bank hybrid identity environment. The goal was to modify the employee's access based on their new role while removing unnecessary permissions associated with their previous position.

### **1. Previous Security Group Removal**

- Removed Daniel Mitchell from SG-Teller-Team in on-premises Active Directory.
- Verified that the employee was no longer a member of the previous security group.
- Applied the principle of least privilege to prevent privilege accumulation.

![Previous Security Group Removal](VirtualBox_CFG-Bank-DC01_26_12_2026_22_56_29.png)

### **2. New Security Group Assignment**

- Added the employee to SG-Branch-Managers based on his new role.
- Verified the updated security group membership in Active Directory.
- Demonstrated Role-Based Access Control (RBAC) during an employee role transition.

![New Security Group Assignment](VirtualBox_CFG-Bank-DC01_26_12_2026_22_56_39.png)

### **3. Hybrid Identity Synchronization**

- Initiated a delta synchronization cycle using Entra Connect Sync.
- Synchronized the updated security group memberships from Active Directory to Microsoft Entra ID.

### **4. Cloud Security Group Validation**

- Verified the employee's membership in SG-Branch-Managers within Microsoft Entra ID.
- Confirmed that the updated group assignment successfully propagated across the hybrid identity environment.

![Entra ID Security Group Validation](VirtualBox_CFG-Bank-DC01_26_12_2026_22_58_55.png)

### **5. Application Access Considerations**

- Removed the employee from the security group associated with the Salesforce enterprise application assignment.
- Demonstrated how group-based application assignments can support access removal during employee role transitions.

Since Salesforce SSO and SCIM provisioning were not configured, application-level deprovisioning and session revocation were outside the scope of this lab.




### **Entra ID Leaver**

**Date: December 27, 2026**

For the final portion of my JML lifecycle lab, I simulated the offboarding of Daniel Mitchell, the employee I previously onboarded as a Retail Bank Teller and later promoted to Branch Manager.

My objective was to remove his existing access, disable his on-premises identity and remove his account from the Microsoft Entra ID synchronization scope.

### **1. Reviewing Existing Access**

- Reviewed the employee's existing security group memberships in Microsoft Entra ID.
- Confirmed that the employee was still a member of SG-Branch-Managers following the previous Mover lab.
- Identified the group membership that needed to be removed during offboarding.

![Existing Branch Manager Membership](VirtualBox_CFG-Bank-DC01_26_12_2026_22_58_55%281%29.png)

![Employee Group Membership](VirtualBox_CFG-Bank-DC01_27_12_2026_20_45_02.png)

### **2. Removing Existing Security Group Membership**

- Navigated Active Directory Users and Computers (ADUC).
- Removed the employee from SG-Branch-Managers.
- Initiated a delta synchronization to reflect the membership changes in Microsoft Entra ID.
- Verified that the employee no longer belonged to any groups in Entra ID.

![Removing Security Group Membership](VirtualBox_CFG-Bank-DC01_27_12_2026_20_47_19.png)

![Cloud Group Removal Validation](VirtualBox_CFG-Bank-DC01_27_12_2026_20_49_15.png)

### **3. Account Deactivation and Synchronization Scope**

One important lesson I took from my previous Okta JML lab was the importance of managing offboarded identities across both on-premises and cloud environments.

- Disabled the employee's on-premises Active Directory account.
- Created a dedicated Disabled Users security group to organize offboarded identities.
- Added the employee to the Disabled Users security group.
- Moved the employee's account outside the Bank_Staff OU synchronization scope.
- Initiated another delta synchronization to reflect the changes in Microsoft Entra ID.

This allowed me to retain the employee's on-premises identity while removing it from the active cloud directory.

![Disabled Users Security Group](VirtualBox_CFG-Bank-DC01_27_12_2026_20_54_16.png)

### **4. Cloud Identity Removal and Validation**

- Searched for the employee's account in Microsoft Entra ID following synchronization.
- Confirmed that the employee was no longer present in the active users directory.
- Attempted to authenticate using the employee's previous username.
- Observed an unsuccessful sign-in attempt.

![Cloud Identity Removal](VirtualBox_CFG-Bank-DC01_27_12_2026_20_57_09.png)

![Authentication Validation](VirtualBox_CFG-Bank-DC01_27_12_2026_20_59_49.png)

### **5. Manual Administration vs. PowerShell Automation**

Although I used PowerShell automation during the Joiner portion of this lab, I intentionally used ADUC for the Mover and Leaver portions.

Since I was managing a single identity, writing an entirely new automation script would have been less efficient than performing the necessary changes directly through ADUC.

I also wanted to demonstrate my ability to navigate Active Directory's administrative interface and perform identity lifecycle operations without relying entirely on scripting.

This reinforced my understanding that automation should be implemented where it provides operational value, rather than simply for the sake of automation.

### **6. Enterprise Application Integration and Lab Scope**

I understand that enterprise identity lifecycle management can involve SAML or OpenID Connect for authentication, SCIM or API-based provisioning, application entitlement management and session revocation.

Although I demonstrated group-based enterprise application assignments during this lab, I did not configure full SSO or automated application provisioning. Application-level deprovisioning and session revocation were therefore outside the scope of this demonstration.

My primary career focus is IAM analysis. However, I intentionally incorporate IAM engineering concepts into my labs because understanding how identity infrastructure operates helps me become a more effective analyst.

Understanding the technical implementation behind identity provisioning, access assignments and deprovisioning allows me to better evaluate access controls, investigate discrepancies and identify potential security risks.
