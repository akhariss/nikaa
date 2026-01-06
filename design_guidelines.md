# Nikaa Wedding Planner — Design Guidelines

## Project Overview
Personal wedding planner mobile app for budget tracking, savings management, vendor coordination, guest management, and automated timeline generation.

**Platform:** React Native Expo  
**Authentication:** Clerk (Google OAuth + Email/Password)  
**Database:** Supabase PostgreSQL with Row Level Security

---

## Architecture Requirements

### Authentication Flow
- **Provider:** Clerk authentication
- **Methods:** Google OAuth (primary), Email/Password (fallback)
- **User Mapping:** `clerkUser.id` → `database.users.clerk_id`
- **Navigation:** Unauthenticated → AuthStack (Clerk screens), Authenticated → AppTabs

### Navigation Structure
**Library:** React Navigation

**Flow:**
1. **AuthStack** (if not authenticated): Clerk login/signup screens
2. **AppTabs** (if authenticated): Bottom tab navigation with 5 tabs
   - Dashboard (Home)
   - Budget Planner
   - Vendors
   - Guests  
   - Profile & Timeline

**Navigation Hierarchy:**
- Root: Tab Navigator (5 tabs)
- Each tab contains its own stack for detail views
- Modals for: Add Budget, Add Saving, Add Vendor, Add Guest, Edit Profile

---

## Screen Specifications

### 1. Dashboard
**Purpose:** Daily progress overview with countdown and quick actions

**Layout:**
- Header: Transparent, greeting text with couple names
- Scrollable content with safe area insets (top: headerHeight + Spacing.xl, bottom: tabBarHeight + Spacing.xl)
- Components:
  - Wedding countdown (days remaining, large typography)
  - Budget summary card (total estimated vs actual)
  - Savings progress bar (current vs target)
  - Quick action buttons (Add Budget, Add Saving, Add Vendor, Add Guest)

### 2. Budget Planner
**Purpose:** Track wedding budget categories with estimated vs actual spending

**Layout:**
- Header: Title "Budget Planner", right button: "+ Add"
- List view with safe area insets
- Components:
  - Category cards showing: name, estimated amount, actual amount, priority badge, progress indicator
  - Empty state: illustration + "Start planning your budget"
  - Floating action button for quick add

**Detail Screen (Modal):**
- Form with fields: Category dropdown, Estimated Amount, Actual Amount, Priority (High/Medium/Low), Notes
- Submit button in header (Save), Cancel in header left

### 3. Savings Tracker
**Purpose:** Record wedding savings with progress visualization

**Layout:**
- Header: Title "Savings", right button: "+ Add"
- Scrollable content with chart at top, list below
- Components:
  - Progress chart (line or bar chart showing cumulative savings over time)
  - Savings list items: date, amount, source, note
  - Total saved vs target indicator

**Form Screen (Modal):**
- Fields: Date picker, Amount input, Source dropdown, Note textarea
- Submit and cancel buttons below form

### 4. Vendor List
**Purpose:** Manage wedding vendor contacts and selections

**Layout:**
- Header: Title "Vendors", search bar, right button: "+ Add"
- Scrollable list/grid of vendor cards
- Components:
  - Vendor cards: name, category badge, phone, email, price estimate, selection toggle
  - Filter by category chips
  - Empty state: "Add your first vendor"

**Detail Screen (Modal):**
- Form: Name, Category dropdown, Phone, Email, Website, Price Estimate, Is Selected toggle, Notes
- Form buttons in header

### 5. Guest List
**Purpose:** Track wedding guests with RSVP status and meal counts

**Layout:**
- Header: Title "Guest List", search bar, right button: "+ Add"
- Table/list view with columns: Name, Group, Pax, RSVP Status
- Components:
  - Guest table with sortable headers
  - Total guest count and total pax summary at top
  - Group filter chips (Family, Friends, Colleagues, etc.)
  - Export button (CSV) in header right (secondary action)

**Form Screen (Modal):**
- Fields: Name, Group dropdown, Pax (number), RSVP Status (Pending/Confirmed/Declined), Note
- Submit button in header

### 6. Profile & Timeline
**Purpose:** User settings and auto-generated wedding timeline milestones

**Layout:**
- Header: Title "Profile"
- Scrollable form content
- Components:
  - Profile section: Partner 1 name, Partner 2 name, Wedding date picker, Target budget
  - Auto-generated timeline (read-only): Milestone cards based on wedding date (12 months before, 6 months, 3 months, 1 month, 1 week)
  - Save button floating at bottom
  - Log out button (bottom of screen, red text)

---

## Atomic Design Structure

### Atoms
- **Button:** Primary, secondary, text variants with 44px min touch target
- **Input:** Text input, number input, date picker with consistent border and padding
- **Text:** Headings (H1-H3), Body, Caption with 14px minimum size
- **Icon:** Feather icons from @expo/vector-icons (NO emojis)
- **Badge:** Priority badges, category badges, RSVP status badges
- **Divider:** Horizontal separator lines

### Molecules
- **FormRow:** Label + Input combination with spacing
- **CardHeader:** Title + action button combination
- **ListItem:** Icon + text + chevron for navigation items
- **ProgressItem:** Label + progress bar + percentage text

### Organisms
- **BudgetCard:** Category name, estimated/actual amounts, priority badge, progress bar
- **SavingsChart:** Chart visualization with legend and totals
- **GuestTable:** Table header + scrollable rows with data
- **VendorCard:** Vendor details with contact info and selection toggle

### Templates
- **DashboardTemplate:** Header + scrollable content + tab bar spacing
- **FormTemplate:** Header + form fields + action buttons with proper insets
- **ListTemplate:** Header with search/filter + scrollable list + FAB

---

## Design System

### Color Palette
- **Primary:** Romantic rose/blush (#D4A5A5 or similar wedding-appropriate color)
- **Secondary:** Soft gold/champagne for accents
- **Background:** White (#FFFFFF)
- **Surface:** Light gray (#F5F5F5) for cards
- **Text Primary:** Dark gray (#333333)
- **Text Secondary:** Medium gray (#666666)
- **Success:** Soft green for completed items
- **Warning:** Amber for pending items
- **Error:** Rose red for over-budget alerts

### Typography
- **Heading 1:** 28px, Semi-bold
- **Heading 2:** 22px, Semi-bold
- **Heading 3:** 18px, Medium
- **Body:** 16px, Regular
- **Caption:** 14px, Regular (minimum readable size)
- **Font Family:** System default (San Francisco for iOS, Roboto for Android)

### Spacing Scale
- **xs:** 4px
- **sm:** 8px
- **md:** 16px
- **lg:** 24px
- **xl:** 32px

### Component Styling Rules
**CRITICAL REQUIREMENTS:**
- **FORBIDDEN:** Inline styles (`style={{}}`), internal CSS/JS blocks
- **REQUIRED:** Global stylesheet file OR NativeWind/Tailwind classes ONLY
- All styling must be defined in theme configuration or global style file
- Use consistent spacing from spacing scale
- Touch targets minimum 44x44px for accessibility

### Visual Feedback
- All touchable elements must have press feedback (opacity change 0.7 or subtle scale)
- Floating action buttons use subtle drop shadow:
  - shadowOffset: {width: 0, height: 2}
  - shadowOpacity: 0.10
  - shadowRadius: 2
- Cards have subtle border or light shadow for depth
- Active/selected states use primary color overlay or border

---

## Interaction Design

### Loading States
- Skeleton screens for list views
- Spinner with "Loading..." text for data fetches
- Disabled button states during form submission

### Empty States
- Illustration or icon (Feather icon, not emoji)
- Helpful message: "No [items] yet"
- Call-to-action button: "Add your first [item]"

### Form Validation
- Real-time validation for required fields
- Error messages below input fields in red
- Submit button disabled until form is valid
- Success toast after successful submission

### Data Privacy
- All data is private per user (enforced by Supabase RLS)
- No sharing or social features
- Only the authenticated user can access their own wedding data

---

## Accessibility Requirements
- Minimum font size: 14px (caption text)
- Minimum touch target: 44x44px
- Color contrast ratio: 4.5:1 for text, 3:1 for UI components
- Semantic labels for all interactive elements
- Keyboard navigation support for forms

---

## Assets Requirements
**NO custom illustrations or heavy graphics**
- Use Feather icons from @expo/vector-icons exclusively
- NO emojis anywhere in the UI
- System icons for common actions (add, edit, delete, search, filter)
- Simple geometric shapes or gradients for empty states if needed