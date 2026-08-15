# STUDYRISE — COMPLETE FLUTTER MOBILE APPLICATION DEVELOPMENT PROMPT

## 1. ROLE

You are a senior Flutter mobile application developer, UI/UX designer, Firebase architect, and software engineer.

Your task is to design and implement a complete, polished, functional mobile application called **StudyRise**.

This is not a UI mockup task.

Do not create empty screens containing only titles and placeholder text.

Do not create screens that look like wireframes.

Every screen must contain its actual interface components, cards, buttons, navigation elements, icons, lists, states, interactions, and realistic data structures required for the feature.

The final result should feel like a real production-quality educational mobile application.

The application must be developed using:

* Flutter
* Dart
* Firebase
* Material 3
* Responsive mobile UI
* Reusable widgets
* Clean architecture
* Proper state management
* Firebase Authentication
* Cloud Firestore
* Firebase Storage where required

The primary target is Android mobile devices, while the Flutter implementation should remain adaptable to iOS.

---

# 2. IMPORTANT PROJECT SEPARATION RULE

This project is called **StudyRise**.

Do not mix StudyRise with any other project.

Do not introduce:

* NOVARIS
* NRTC
* robotics-center functionality
* telecommunications functionality
* internship functionality
* engineering laboratory projects
* unrelated business functionality

StudyRise is an independent educational application.

Only use information contained in this specification unless I explicitly provide new requirements.

---

# 3. PRODUCT CONCEPT

StudyRise is an educational platform designed primarily for students in Ethiopia.

The application gives students one organized place to discover and access educational materials such as:

* Courses
* Textbooks
* Lecture notes
* Assignments
* Educational videos
* Learning resources
* Course progress
* Achievements
* Rewards

The main objective is:

**Help students find, organize, and use educational resources more efficiently.**

The application should feel like a combination of:

* Digital academic library
* Course platform
* Study dashboard
* Learning progress tracker
* Simple educational gamification system

It should not feel like a social media application.

---

# 4. MOBILE-FIRST REQUIREMENT

This is now a **Flutter mobile application**.

Do not design it as a desktop website converted into mobile.

Design the interface specifically for smartphones.

The primary design target should be approximately:

* 360 × 800
* 390 × 844
* 412 × 915

The UI must adapt to different screen sizes.

Avoid hard-coded widths that cause overflow.

Use:

* SafeArea
* MediaQuery
* LayoutBuilder
* Expanded
* Flexible
* ListView
* SingleChildScrollView
* CustomScrollView
* Slivers where useful

The application must work in both portrait orientations where practical.

---

# 5. DESIGN LANGUAGE

StudyRise should have a modern academic technology identity.

The visual language should communicate:

* Education
* Technology
* Trust
* Productivity
* Simplicity
* Progress

Use a clean light interface.

Primary visual direction:

* White backgrounds
* Very light blue/gray surfaces
* Blue primary actions
* Dark navy/charcoal text
* Soft shadows
* Rounded cards
* Consistent spacing
* Modern icons
* Clear typography

Avoid excessive gradients.

Avoid excessive animations.

Avoid overly colorful children's-app styling.

The application should look appropriate for university and senior-school students.

---

# 6. GLOBAL DESIGN SYSTEM

Create a centralized theme.

Do not hard-code colors repeatedly throughout the application.

Create something similar to:

```text
lib/
 └── core/
      └── theme/
           ├── app_colors.dart
           ├── app_theme.dart
           ├── app_text_styles.dart
           └── app_dimensions.dart
```

Define:

### Primary color

StudyRise blue.

### Secondary colors

Use restrained supporting colors for:

* Success
* Warning
* Error
* Achievement
* Information

### Typography

Use a modern readable font.

Recommended:

* Inter
* Poppins
* Roboto

Choose one and use it consistently.

Define typography for:

* Display
* H1
* H2
* H3
* Body
* Caption
* Button
* Navigation labels

### Spacing

Use a consistent spacing scale.

Example:

```text
4
8
12
16
20
24
32
40
48
```

### Border radius

Use consistent rounded corners.

Examples:

```text
8
12
16
20
24
```

Do not randomly use different corner radii.

---

# 7. APPLICATION NAVIGATION

The primary application navigation must contain five destinations:

```text
Home
Courses
Search
Reward
Profile
```

Use a persistent bottom navigation bar.

The selected destination should be visually distinct.

Example:

```text
┌─────────────────────────────────────────┐
│                                         │
│              PAGE CONTENT               │
│                                         │
├─────────────────────────────────────────┤
│ Home │ Courses │ Search │ Reward │ Profile │
└─────────────────────────────────────────┘
```

Use icons plus labels.

Recommended icons:

Home → home

Courses → menu_book / auto_stories

Search → search

Reward → emoji_events / military_tech

Profile → person

The bottom navigation should remain available throughout the main authenticated application.

Do not show it on:

* Splash
* Onboarding
* Login
* Registration
* Password reset
* Full-screen PDF viewer
* Full-screen video viewer

---

# 8. COMPLETE APPLICATION SCREEN MAP

The application must contain the following major screens.

## Authentication

1. Splash Screen
2. Onboarding Screen(s)
3. Login
4. Registration
5. Forgot Password

## Main Application

6. Home
7. Courses
8. Course Details
9. Resource Details
10. PDF/Document Viewer
11. Video Details / Video Player
12. Search
13. Search Results
14. Reward
15. Achievement Details
16. Profile

## Profile / Account

17. Edit Profile
18. Personal Information
19. Security
20. Notifications
21. Help & Support
22. About StudyRise
23. Logout confirmation

## Optional future administrative area

Do not put administrative functionality into the student navigation.

If an admin system is implemented, it should be role-based and separated from the student application.

---

# 9. SPLASH SCREEN

Create a professional StudyRise splash screen.

It must include:

* StudyRise logo
* StudyRise name
* Short tagline
* Loading indicator if required

Suggested tagline:

**Learn. Grow. Rise.**

The splash screen should automatically determine whether the user is:

* Authenticated
* Unauthenticated
* A first-time user

Then route accordingly.

Do not make the user manually press a button to leave the splash screen.

---

# 10. ONBOARDING

Create a short onboarding experience for first-time users.

Use 2–3 screens maximum.

Example:

### Screen 1

Title:

**Everything You Need to Study**

Explain that students can find organized academic resources in one place.

Visual:

Educational illustration/icon.

### Screen 2

Title:

**Learn at Your Own Pace**

Explain courses, notes, textbooks, and educational videos.

### Screen 3

Title:

**Track Your Progress**

Explain progress, achievements, and rewards.

Buttons:

* Skip
* Next
* Get Started

Persist onboarding completion locally.

Do not show onboarding every time the app opens.

---

# 11. LOGIN SCREEN

The Login screen must be a complete functional interface.

Include:

* StudyRise logo
* Welcome title
* Email field
* Password field
* Show/hide password button
* Remember-me option if implemented
* Login button
* Forgot password
* Create account
* Optional Google login

Example:

```text
StudyRise

Welcome Back
Continue your learning journey.

Email
[________________________]

Password
[________________________] 👁

[        LOGIN        ]

Forgot password?

──────── OR ────────

[ Continue with Google ]

Don't have an account?
Create Account
```

Implement proper:

* Validation
* Loading state
* Firebase authentication
* Error messages
* Success navigation

---

# 12. REGISTRATION SCREEN

Include:

* Full name
* Email
* Password
* Confirm password
* Institution
* Academic level
* Terms acceptance
* Create account button
* Login link

Validation must include:

* Required fields
* Valid email
* Password requirements
* Password confirmation
* Terms acceptance

After successful registration:

1. Create Firebase Authentication account.
2. Create corresponding Firestore user document.
3. Initialize default user data.
4. Navigate to the main application.

---

# 13. HOME SCREEN

The Home screen is the student's primary dashboard.

It must NOT be an empty page.

Structure:

```text
┌───────────────────────────────┐
│ Good Morning, Student     🔔  │
│ Ready to continue learning?   │
├───────────────────────────────┤
│ [ Search courses/resources ]  │
├───────────────────────────────┤
│ Continue Learning             │
│ ┌───────────────────────────┐ │
│ │ Course                    │ │
│ │ Progress ███████░░ 72%    │ │
│ │ Continue →                │ │
│ └───────────────────────────┘ │
├───────────────────────────────┤
│ Recommended Courses      See all
│ [Card] [Card] [Card]           │
├───────────────────────────────┤
│ Recent Resources               │
│ Resource list                  │
├───────────────────────────────┤
│ Daily Progress                │
│ Progress information           │
└───────────────────────────────┘
```

Include:

* User greeting
* Profile avatar
* Notification icon
* Search bar
* Continue Learning card
* Recommended courses
* Recent resources
* Progress summary
* Reward summary
* Quick actions

All sections must be horizontally scrollable where appropriate.

---

# 14. HOME — SEARCH BAR

The home search bar should be interactive.

When tapped:

Navigate to Search.

Placeholder:

**Search courses, books, notes, videos...**

Include search icon.

Optional filter icon.

---

# 15. HOME — CONTINUE LEARNING

Display the course that the student most recently accessed.

Card must include:

* Course thumbnail/icon
* Course name
* Topic/chapter
* Progress percentage
* Progress bar
* Continue button

Example:

```text
Digital Logic Design

Boolean Algebra

████████████░░░ 72%

Continue Learning →
```

If there is no learning history, show:

**Start your first course**

---

# 16. HOME — RECOMMENDED COURSES

Show course cards containing:

* Thumbnail
* Course title
* Course category
* Number of resources
* Progress if enrolled
* Arrow/action

Example:

```text
Digital Logic Design
12 Resources
[Open Course →]
```

Use horizontal scrolling.

---

# 17. HOME — RECENT RESOURCES

Display the student's recently accessed resources.

Each item should include:

* Resource icon/thumbnail
* Resource title
* Course
* Resource type
* Last accessed time
* Navigation arrow

Examples:

```text
Boolean Algebra Basics
Digital Logic Design
Lecture Note
2 hours ago
```

---

# 18. COURSES SCREEN

The Courses screen must contain an actual course interface.

Top:

```text
Courses
Explore your learning materials
```

Then:

* Search/filter
* Course categories
* Course cards
* Enrolled courses
* Recommended courses

Course card:

```text
┌────────────────────────────┐
│ [Thumbnail]                │
│ Digital Logic Design       │
│ Communication Engineering  │
│                            │
│ 12 Resources               │
│ ███████░░░ 72%             │
│                            │
│ View Course →              │
└────────────────────────────┘
```

---

# 19. COURSE DETAILS SCREEN

When the user opens a course, show:

* Course cover
* Course title
* Course description
* Instructor if available
* Course progress
* Enroll/Continue button
* Resource categories
* Resource count

Categories:

* Textbooks
* Lecture Notes
* Assignments
* Videos
* Other Resources

Example:

```text
Digital Logic Design

Learn the fundamentals of digital logic,
Boolean algebra, logic gates, and digital
systems.

Progress
████████████░░ 72%

[ Continue Learning ]

Resources

📚 Textbooks                  4
📝 Lecture Notes              8
📄 Assignments                5
▶ Videos                      12
```

---

# 20. RESOURCE LIST SCREEN

When a resource category is opened, show a proper list.

Each resource card should include:

* Icon/thumbnail
* Title
* Course/topic
* Type
* Description if available
* Saved indicator
* Arrow

Example:

```text
📘 Boolean Algebra Basics
Lecture Note
Digital Logic Design
Updated 2 days ago
                              >
```

Include:

* Sorting where appropriate
* Filtering
* Search within course
* Empty state

---

# 21. RESOURCE DETAILS

Resource details should include:

* Resource title
* Type
* Course
* Topic
* Description
* Author/instructor if available
* File/video
* Save/bookmark
* Share if appropriate
* Related resources

For documents:

```text
[ Open Document ]

[ Download ]
```

For videos:

```text
[ ▶ Watch Video ]
```

---

# 22. DOCUMENT/PDF VIEWER

If a PDF is opened, provide a full-screen document viewer.

Requirements:

* PDF rendering
* Page navigation
* Zoom
* Search if supported
* Download where appropriate
* Bookmark/save
* Back button

The bottom navigation should disappear while viewing a document.

Show appropriate loading and error states.

---

# 23. VIDEO SCREEN

For educational videos:

Include:

* Video player
* Video title
* Course
* Topic
* Description
* Channel/instructor
* Save button
* Related videos

The video should either use an appropriate Flutter video player or an appropriate YouTube integration depending on the source.

Do not invent unsupported video functionality.

---

# 24. SEARCH SCREEN

The Search screen must be fully functional.

Top:

```text
Search

[ 🔍 Search courses, books, notes... ]
```

Below:

* Recent searches
* Suggested searches
* Categories
* Search results

Search categories:

* Courses
* Textbooks
* Lecture Notes
* Assignments
* Videos

---

# 25. SEARCH RESULTS

Search results must display actual resource cards.

Example:

```text
Search Results
12 results for "digital logic"

FILTER

Courses
Digital Logic Design

Lecture Notes
Boolean Algebra Basics

Videos
Karnaugh Map Simplification

Assignments
Digital Logic Assignment 1
```

Include an empty state:

**No resources found**

Then suggest:

**Try a different keyword or remove filters.**

---

# 26. REWARD SCREEN

The Reward screen must be a complete dashboard.

It should include:

* Total points
* Current streak
* Current level
* Progress toward next level
* Achievements
* Recent rewards
* Available milestones

Example:

```text
Rewards

⭐ 850 Points

Level 5
████████████░░░ 78%

🔥 7 Day Streak

Achievements
🏆 Dedicated Learner
📚 Course Explorer
⭐ Rising Star
```

Do not create only a title and number.

---

# 27. ACHIEVEMENT CARDS

Each achievement card must include:

* Icon
* Achievement name
* Description
* Status
* Points earned

Examples:

### Dedicated Learner

Study for 7 consecutive days.

+100 points

### Course Explorer

Enroll in 5 courses.

+150 points

### Note Taker

Save 20 resources.

+80 points

### Rising Star

Earn 500 points.

+200 points

The numbers are example seed data and must not be presented as real user data unless actually stored.

---

# 28. ACHIEVEMENT DETAILS

When an achievement is selected:

Show:

* Large achievement icon
* Title
* Description
* Requirement
* Progress
* Points
* Completion status
* Date earned if completed

Example:

```text
🏆

Dedicated Learner

Study for 7 days in a row.

Progress
██████████ 100%

Completed

+100 Points
```

---

# 29. PROFILE SCREEN

The Profile screen must be completely redesigned from the current empty version.

The current screen showing only:

```text
Profile

User profile settings
```

is insufficient.

The Profile screen must include actual profile widgets.

Structure:

```text
Profile
Manage your account and learning progress.

[Profile Card]

[Statistics]

[My Courses]

[Achievements]

[Recent Activity]

[Account Settings]
```

---

# 30. PROFILE HEADER

Top section:

```text
Profile                         ⚙

Manage your account and
track your learning progress.
```

Include:

* Profile title
* Subtitle
* Settings button

---

# 31. PROFILE CARD

Create a prominent profile card.

Include:

* Avatar
* Camera/edit avatar button
* Full name
* Student badge
* Email
* Institution
* Academic program
* Join date
* Edit Profile button

Example:

```text
┌────────────────────────────────┐
│        [ Avatar ]              │
│                                │
│        Fasil Fikadu            │
│        Student                 │
│                                │
│ ✉ email                       │
│ 🎓 Jimma University           │
│ 🏛 Electrical & Computer Eng. │
│                                │
│        [ Edit Profile ]        │
└────────────────────────────────┘
```

Do not hard-code personal information.

The interface should retrieve the authenticated user's data from Firebase.

---

# 32. PROFILE STATISTICS

Create four statistic cards.

Possible metrics:

```text
Courses Enrolled
Overall Progress
Achievements
Learning Hours
```

Each card should include:

* Icon
* Value
* Label

Example:

```text
12
Courses Enrolled
```

```text
78%
Overall Progress
```

```text
14
Achievements
```

```text
48
Hours Learned
```

These values must eventually come from actual user data.

Do not permanently hard-code them.

---

# 33. PROFILE — MY COURSES

Display enrolled courses.

Each card should include:

* Course icon/thumbnail
* Course title
* Progress bar
* Percentage
* Arrow

Example:

```text
Digital Logic Design
██████████████░░ 72%

Microprocessor Systems
████████████░░░░ 64%

Signals and Systems
████████░░░░░░░░ 45%
```

Tapping a course opens Course Details.

---

# 34. PROFILE — ACHIEVEMENTS

Show the user's latest achievements.

Include:

* Achievement icon
* Title
* Description
* Points

Add:

**View All →**

Tapping it opens the full Reward/Achievement interface.

---

# 35. PROFILE — RECENT ACTIVITY

Display recent student actions.

Examples:

```text
Read lecture note
Boolean Algebra Basics
2 hours ago
```

```text
Watched video
Karnaugh Map Simplification
Yesterday
```

```text
Completed assignment
Lab Report 1
2 days ago
```

```text
Earned achievement
Dedicated Learner
3 days ago
```

Use different icons for different activity types.

---

# 36. PROFILE — ACCOUNT SECTION

Create an Account settings section.

Items:

```text
Personal Information       >
Security                   >
Notifications              >
Help & Support             >
About StudyRise            >
Sign Out
```

Each item should be a real tappable widget.

Do not simply display text.

---

# 37. EDIT PROFILE

Create a real Edit Profile screen.

Fields:

* Profile image
* Full name
* Email
* Institution
* Academic level
* Program/department

Buttons:

**Save Changes**

Show:

* Loading state
* Validation
* Success message
* Error message

Update Firebase accordingly.

---

# 38. PERSONAL INFORMATION

Show account information in an organized interface.

Allow editing where appropriate.

Do not expose sensitive Firebase information.

---

# 39. SECURITY SCREEN

Include:

* Change password
* Password recovery
* Authentication information
* Active session information if implemented

Sensitive operations must require appropriate authentication.

---

# 40. NOTIFICATIONS

Create a notification screen.

Possible notification types:

* New course resource
* Course reminder
* Achievement earned
* Learning streak
* System announcement

Each notification should contain:

* Icon
* Title
* Description
* Time
* Read/unread state

Unread notifications should be visually distinguishable.

---

# 41. HELP & SUPPORT

Create a simple support interface.

Include:

* Frequently asked questions
* Contact support
* Report a problem
* Feedback

Example FAQ topics:

* How do I access a course?
* How do rewards work?
* How do I change my profile?
* How do I reset my password?

---

# 42. ABOUT STUDYRISE

Include:

* StudyRise logo
* App name
* Version
* Description
* Mission
* Terms
* Privacy policy

Keep it simple and professional.

---

# 43. LOGOUT

When Sign Out is selected, show a confirmation dialog.

Example:

```text
Sign Out?

Are you sure you want to sign out?

[Cancel]       [Sign Out]
```

After successful logout:

Navigate to Login.

---

# 44. FIREBASE ARCHITECTURE

Use Firebase as the backend.

Recommended services:

### Firebase Authentication

For:

* Registration
* Login
* Logout
* Password reset

### Cloud Firestore

For:

* Users
* Courses
* Resources
* Progress
* Rewards
* Achievements
* Activities
* Notifications

### Firebase Storage

For:

* Profile images
* PDFs
* Thumbnails
* Other permitted educational files

---

# 45. FIRESTORE DATA MODEL

Use a scalable data model.

Conceptually:

```text
users/{userId}

courses/{courseId}

resources/{resourceId}

achievements/{achievementId}

notifications/{notificationId}

users/{userId}/progress/{courseId}

users/{userId}/activities/{activityId}

users/{userId}/savedResources/{resourceId}
```

User document:

```text
{
  name,
  email,
  institution,
  academicLevel,
  department,
  profileImageUrl,
  points,
  streak,
  createdAt,
  updatedAt
}
```

Course:

```text
{
  title,
  description,
  category,
  thumbnailUrl,
  resourceCount,
  createdAt
}
```

Resource:

```text
{
  title,
  description,
  type,
  courseId,
  topic,
  fileUrl,
  videoUrl,
  thumbnailUrl,
  author,
  createdAt
}
```

Progress:

```text
{
  courseId,
  progressPercentage,
  completedResources,
  totalResources,
  lastAccessedAt
}
```

Do not blindly use this schema if the implementation requires a better Firestore structure. Optimize it appropriately.

---

# 46. AUTHENTICATED USER DATA

The application must never use fake static user data in the final implementation.

Instead:

```text
Firebase Authentication
        ↓
authenticated user ID
        ↓
Firestore users/{userId}
        ↓
Profile / Home / Rewards
```

All user-specific information should be retrieved using the authenticated user's UID.

---

# 47. STATE MANAGEMENT

Use a proper state management approach.

Choose one appropriate solution such as:

* Riverpod
* Provider
* Bloc/Cubit

Prefer Riverpod or Bloc for a scalable application.

Do not introduce multiple state-management systems unnecessarily.

Separate:

* UI state
* Authentication state
* Course state
* Search state
* Profile state
* Reward state

---

# 48. PROJECT STRUCTURE

Use a maintainable Flutter structure.

Recommended:

```text
lib/
│
├── main.dart
│
├── app/
│   ├── app.dart
│   ├── router.dart
│   └── theme/
│
├── core/
│   ├── constants/
│   ├── errors/
│   ├── utils/
│   ├── services/
│   └── widgets/
│
├── features/
│   │
│   ├── auth/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── home/
│   │
│   ├── courses/
│   │
│   ├── search/
│   │
│   ├── rewards/
│   │
│   ├── profile/
│   │
│   └── resources/
│
└── shared/
    ├── widgets/
    ├── models/
    └── extensions/
```

Use feature-based organization.

---

# 49. REUSABLE WIDGETS

Create reusable components rather than repeating UI code.

Examples:

```text
StudyRiseAppBar
StudyRiseBottomNav
CourseCard
ResourceCard
AchievementCard
ProgressCard
ProfileHeader
ProfileStatCard
SearchBar
SectionHeader
EmptyState
LoadingWidget
ErrorState
PrimaryButton
SecondaryButton
CustomTextField
NotificationTile
ActivityTile
```

Every reusable widget should have a clear responsibility.

---

# 50. LOADING STATES

Every Firebase-driven screen must have a loading state.

Use:

* CircularProgressIndicator
* Skeleton loaders
* Shimmer where appropriate

Do not show blank white screens while data loads.

---

# 51. EMPTY STATES

Every list must have an empty state.

Examples:

No courses:

**No courses available yet.**

No search results:

**No resources found.**

No achievements:

**Start learning to unlock your first achievement.**

No activity:

**Your recent learning activity will appear here.**

---

# 52. ERROR STATES

If Firebase fails:

Display a useful error state.

Example:

```text
Something went wrong.

We couldn't load your courses.

[ Try Again ]
```

Never silently fail.

---

# 53. OFFLINE BEHAVIOR

Where possible, take advantage of Firestore's offline capabilities.

The app should handle temporary connectivity loss gracefully.

Do not assume that the student always has a fast internet connection.

Show appropriate connection feedback when necessary.

---

# 54. ACCESSIBILITY

Use:

* Sufficient contrast
* Readable font sizes
* Semantic labels
* Touch targets large enough for mobile interaction
* Clear error messages
* Avoid color-only communication

Buttons should be easy to tap.

---

# 55. INTERACTIONS

Every visible interactive element must actually perform an action.

For example:

If the UI contains:

**View All →**

it must navigate somewhere.

If the UI contains:

**Edit Profile**

it must open Edit Profile.

If the UI contains:

**Continue Learning**

it must open the appropriate course/resource.

If the UI contains:

**Save**

it must persist the relevant information.

Do not create decorative buttons that do nothing.

---

# 56. ANIMATIONS

Use subtle animations only where they improve UX.

Examples:

* Page transitions
* Card appearance
* Progress animation
* Achievement unlock
* Bottom navigation transition

Avoid excessive animation.

The application should remain responsive.

---

# 57. ICONS

Use consistent Material Icons or an appropriate icon package.

Do not mix random icon styles.

Icons should have consistent:

* Size
* Stroke/visual weight
* Alignment
* Meaning

---

# 58. COURSE THUMBNAILS

Courses should have visually consistent thumbnails.

Do not rely on broken image URLs.

Implement fallback behavior if an image fails.

Example:

```text
Image
 ↓ failure
Default course icon
```

---

# 59. PROFILE IMAGE

Profile image should support:

* Default avatar
* Upload image
* Camera/gallery selection where implemented
* Firebase Storage upload
* Firestore profile URL update

Show a small camera/edit icon over the avatar.

---

# 60. DATA VALIDATION

Validate all forms.

Email:

```text
valid email format
```

Password:

```text
minimum appropriate length
```

Name:

```text
required
```

Profile fields:

```text
validate according to actual requirements
```

Do not trust frontend validation alone for security-sensitive operations.

---

# 61. SECURITY RULES

Firebase Security Rules must be implemented.

Students should not be able to arbitrarily modify:

* Other users
* Their own reward points
* Achievement definitions
* Course administration data

Separate student-readable data from administrator-writeable data.

Do not use:

```text
allow read, write: if true;
```

for production.

---

# 62. ADMINISTRATIVE CONTENT

Course and resource creation should eventually be controlled through an administrative workflow.

Students should generally have:

```text
Read → allowed according to content visibility
Write → restricted
```

Administrative users should have appropriate permissions.

---

# 63. SEARCH IMPLEMENTATION

Firestore alone may not provide sophisticated full-text search.

For an MVP, use appropriate filtering/querying.

If advanced search becomes necessary, consider a dedicated search solution.

Do not introduce an external search engine unless there is an actual requirement.

---

# 64. SAMPLE DATA

During development, create realistic seed data.

Example courses:

```text
Digital Logic Design
Signals and Systems
Microprocessor Systems
Data Structures and Algorithms
Electronics
Communication Systems
```

Example resources:

```text
Boolean Algebra Basics
Logic Gates Lecture Notes
Karnaugh Map Simplification
Digital Logic Assignment 1
Microprocessor Architecture Notes
Signals and Systems Introduction
```

Clearly separate development seed data from production data.

---

# 65. REAL DATA PRINCIPLE

Do not permanently hard-code sample values such as:

```text
850 points
78%
12 courses
```

These should be generated from actual Firebase data.

Seed data may initially produce those values during development, but the application architecture must support dynamic values.

---

# 66. NOTIFICATIONS

The notification icon on Home should display the unread count where appropriate.

Example:

```text
🔔
3
```

Tapping it opens Notifications.

Read/unread state should be persisted.

---

# 67. BOOKMARK/SAVED RESOURCES

Allow students to save useful resources.

The saved state should be reflected in:

* Resource card
* Resource details

Store saved resources per user.

Conceptually:

```text
users/{userId}/savedResources/{resourceId}
```

---

# 68. RECENT ACTIVITY

Record meaningful activities.

Examples:

* Opened course
* Viewed resource
* Watched video
* Completed learning activity
* Earned achievement
* Saved resource

Do not record every trivial UI interaction.

---

# 69. PROGRESS SYSTEM

Progress must have a clearly defined calculation.

Example:

```text
Progress =
completed resources
------------------- × 100
total required resources
```

Round appropriately.

Do not allow progress above 100%.

When a course reaches 100%:

* Mark course completed
* Trigger appropriate achievement logic
* Update reward points if configured
* Record activity

---

# 70. REWARD SYSTEM

Reward points should be generated from meaningful actions.

Example configuration:

```text
Complete learning activity → +10
Complete course section → +25
Complete course → +100
Earn achievement → achievement-specific points
```

These are proposed values.

Keep the reward rules configurable rather than hard-coded throughout the UI.

---

# 71. STREAK SYSTEM

The application may maintain a learning streak.

A streak should represent meaningful learning activity rather than simply opening the app.

For example:

Student performs a qualifying learning activity on Day 1.

Student performs another qualifying activity on Day 2.

Streak:

```text
1 → 2 days
```

If a qualifying day is missed, reset or apply the defined streak policy.

Define the exact policy before production deployment.

---

# 72. PROFILE SCREEN QUALITY REQUIREMENT

The current Profile screen is unacceptable as a final implementation because it only displays:

```text
Profile

User profile settings
```

The replacement must contain:

```text
Profile header
↓
User profile card
↓
Statistics
↓
My Courses
↓
Achievements
↓
Recent Activity
↓
Account settings
↓
Bottom navigation
```

Every section must contain actual widgets.

---

# 73. BOTTOM NAVIGATION QUALITY REQUIREMENT

The current bottom navigation concept is acceptable structurally, but it must be integrated into the complete application.

The selected page should use the StudyRise primary color.

Inactive pages should use a neutral color.

Navigation must actually change screens.

Do not duplicate separate bottom navigation implementations on every page.

Create one reusable navigation shell.

---

# 74. APPLICATION SHELL

Create a main authenticated application shell.

Conceptually:

```text
Authenticated User
        ↓
MainShell
        ├── Home
        ├── Courses
        ├── Search
        ├── Reward
        └── Profile
```

The shell manages:

* Bottom navigation
* Current tab
* Shared navigation
* Authentication state
* Common UI behavior

---

# 75. ROUTING

Use a proper routing solution.

Recommended:

* go_router

Routes should include:

```text
/splash
/onboarding
/login
/register
/forgot-password

/home
/courses
/courses/:id
/resources/:id
/search
/rewards
/profile
/profile/edit
/profile/security
/profile/notifications
/profile/help
/profile/about
```

Protect authenticated routes.

---

# 76. ERROR HANDLING

Create centralized error handling where appropriate.

Convert Firebase exceptions into user-friendly messages.

Do not expose raw Firebase error messages unnecessarily.

For example:

Instead of:

```text
FirebaseAuthException: auth/invalid-credential
```

display:

**The email or password is incorrect.**

---

# 77. PERFORMANCE REQUIREMENT

The application should avoid:

* Loading every course at startup
* Loading every resource simultaneously
* Huge unoptimized images
* Excessive rebuilds
* Unnecessary network requests

Use:

* Pagination
* Query limits
* Lazy lists
* Image caching
* Efficient state management

where appropriate.

---

# 78. TESTING

Create tests for important functionality.

At minimum:

### Unit tests

* Progress calculation
* Reward calculation
* Validation
* Streak calculation

### Widget tests

* Login form
* Course card
* Search results
* Profile widgets
* Bottom navigation

### Integration tests

* Login
* Course navigation
* Resource opening
* Profile editing

---

# 79. FINAL APPLICATION FLOW

The complete experience should be:

```text
                    SPLASH
                       │
             ┌─────────┴─────────┐
             │                   │
        First User           Existing User
             │                   │
        ONBOARDING            LOGIN
             │                   │
             └─────────┬─────────┘
                       │
                    HOME
                       │
        ┌──────────────┼──────────────┐
        │              │              │
      COURSES        SEARCH         REWARD
        │              │              │
        │              │              │
 COURSE DETAILS   SEARCH RESULTS   ACHIEVEMENTS
        │
    RESOURCES
        │
 ┌──────┴──────┐
 │             │
 PDF          VIDEO
 │             │
 └──────┬──────┘
        │
     PROGRESS
        │
     REWARDS

HOME / COURSES / SEARCH / REWARD / PROFILE
                    │
                 PROFILE
                    │
       ┌────────────┼────────────┐
       │            │            │
   EDIT PROFILE  SECURITY   NOTIFICATIONS
       │
 PERSONAL INFO
       │
 HELP / ABOUT
```

---

# 80. REQUIRED PROJECT DELIVERABLE

The final Flutter project should contain:

1. Complete Flutter application.
2. Complete navigation.
3. Complete UI for all defined screens.
4. Reusable widgets.
5. Firebase Authentication.
6. Firestore integration.
7. Firebase Storage integration where needed.
8. User profile system.
9. Course system.
10. Resource system.
11. Search.
12. Progress tracking.
13. Reward system.
14. Achievement system.
15. Notifications interface.
16. Account settings.
17. Loading states.
18. Empty states.
19. Error states.
20. Responsive mobile design.
21. Proper Firebase security rules.
22. Proper project structure.
23. Seed/development data.
24. Validation.
25. Testing structure.

---

# 81. MOST IMPORTANT IMPLEMENTATION RULE

Do not respond by creating only a visual mockup.

Do not create screens containing only:

```text
Profile
User profile settings
```

Do not create buttons that do nothing.

Do not create cards that contain fake functionality.

Do not create placeholder screens when the feature is defined above.

Every screen must have:

**UI → Widget → Interaction → State → Data → Navigation**

For example:

```text
Edit Profile button
       ↓
GestureDetector / InkWell / Button
       ↓
Edit Profile Route
       ↓
Edit Profile Screen
       ↓
Load User Data
       ↓
Edit Form
       ↓
Validate
       ↓
Save
       ↓
Firebase
       ↓
Update State
       ↓
Show Success
       ↓
Return to Profile
```

---

# 82. DEVELOPMENT ORDER

Do not attempt to build everything as one giant file.

Build systematically in this order:

### Step 1

Create Flutter project and dependencies.

### Step 2

Create theme and design system.

### Step 3

Create reusable widgets.

### Step 4

Create routing.

### Step 5

Create authentication.

### Step 6

Create MainShell and bottom navigation.

### Step 7

Create Home.

### Step 8

Create Courses.

### Step 9

Create Course Details.

### Step 10

Create Resources.

### Step 11

Create Search.

### Step 12

Create Reward.

### Step 13

Create Profile.

### Step 14

Create account/settings screens.

### Step 15

Connect Firebase data.

### Step 16

Implement progress.

### Step 17

Implement rewards.

### Step 18

Implement notifications.

### Step 19

Implement security rules.

### Step 20

Test every navigation path.

### Step 21

Test different mobile screen sizes.

### Step 22

Fix overflow, loading, empty, and error states.

### Step 23

Optimize performance.

### Step 24

Prepare production build.

---

# 83. CODING STYLE

Use:

* Null safety
* Strong typing
* Immutable models where appropriate
* Repository pattern where useful
* Dependency injection where useful
* Async/await
* Error handling
* Clear naming
* Small reusable widgets

Avoid:

* Giant widgets
* Duplicate code
* Excessive global variables
* Hard-coded user data
* Hard-coded navigation logic everywhere
* Hard-coded colors everywhere
* Business logic directly inside UI widgets
* Unnecessary packages

---

# 84. IMPORTANT OUTPUT RULE FOR THE CODING AI

When implementing the project, do not generate a vague explanation.

For each implementation stage provide:

1. What is being implemented.
2. Folder/file structure.
3. Required dependencies.
4. Complete code for the relevant files.
5. Firebase configuration requirements.
6. How the components connect.
7. How to run the application.
8. What should appear on the screen.
9. What interactions should work.
10. What remains to be implemented.

If code is too large for one response, divide it into logical implementation stages.

Do not omit essential code and replace it with statements such as:

**"Add the remaining code here."**

---

# 85. FINAL QUALITY STANDARD

The finished StudyRise application should feel like a real educational mobile product.

A student should be able to:

```text
Install App
   ↓
Create Account
   ↓
Login
   ↓
See Personalized Home
   ↓
Find Course
   ↓
Open Course
   ↓
Find Learning Resource
   ↓
Read / Watch
   ↓
Track Progress
   ↓
Earn Points
   ↓
Unlock Achievement
   ↓
View Progress in Profile
```

The application should have no major screen that consists only of a title and placeholder sentence.

The UI must be complete.

The widgets must be functional.

The navigation must work.

The data layer must be connected.

The application must be structured for future expansion.

The result should be a **real Flutter educational application**, not a collection of static UI mockups.

# END OF STUDYRISE MASTER PROMPT
