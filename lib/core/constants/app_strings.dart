/// All user-facing text lives here, not inside screens.
class AppStrings {
  AppStrings._();

  // App
  static const appName = 'Due This Week?';
  static const tagline = 'Your class deadlines, shared';

  // Welcome
  static const getStarted = 'Get started';
  static const continueAsGuest = 'Continue as guest';

  // Sign in / Create account
  static const signIn = 'Sign in';
  static const createAccount = 'Create account';
  static const joinYourClass = 'Join your class';
  static const welcomeBack = 'Welcome back';
  static const createSubtitle = 'Create an account to see and add updates.';
  static const signInSubtitle = 'Sign in to see your class updates.';
  static const back = 'Back';
  static const showPassword = 'Show password';
  static const hidePassword = 'Hide password';

  static const nameLabel = 'Full name';
  static const nameHint = 'Your full name';
  static const emailLabel = 'Email';
  static const emailHint = 'you@university.edu';
  static const passwordLabel = 'Password';
  static const passwordHint = 'At least 6 characters';
  static const classCodeLabel = 'Class code';
  static const classCodeHint = 'Enter the code from your class';
  static const classCodeHelper = 'Ask your class for the code.';

  // Validation messages
  static const nameRequired = 'Enter your name';
  static const nameTooShort = 'Name is too short';
  static const emailRequired = 'Enter your email';
  static const emailInvalid = 'Enter a valid email address';
  static const passwordRequired = 'Enter a password';
  static const passwordTooShort = 'Use at least 6 characters';
  static const classCodeRequired = 'Enter your class code';

  // Navigation
  static const navPlanner = 'Planner';
  static const navSubjects = 'Subjects';
  static const addUpdate = 'Add update';

  // Planner
  static const plannerTitle = 'This week';
  static const today = 'Today';
  static const previousWeek = 'Previous week';
  static const nextWeek = 'Next week';
  static const filterAll = 'All';
  static const subjectFilterPrefix = 'Subject';
  static const emptyTitle = 'Nothing due this week';
  static const emptyMessage = 'Spotted a quiz or deadline? Add it for your class.';
  static const addAnUpdate = 'Add an update';
  static const errorTitle = 'Could not load updates';
  static const tryAgain = 'Try again';

  // Subjects
  static const subjectsTitle = 'Subjects';
  static const noSubjects = 'No subjects set up yet';

  // Details
  static const dueLabel = 'Due';
  static const detailsLabel = 'Details';
  static const sourceLabel = 'Source';
  static const addedByLabel = 'Added by';
  static const notAvailableTitle = 'This update is no longer available';
  static const notAvailableMessage = 'It may have been deleted.';
  static const backToPlanner = 'Back to planner';

  // Add / edit form
  static const editUpdate = 'Edit update';
  static const close = 'Close';
  static const titleLabel = 'Title *';
  static const titleHint = 'e.g. Quiz 03';
  static const subjectLabel = 'Subject *';
  static const subjectHint = 'Choose a subject';
  static const typeLabel = 'Type *';
  static const dueDateLabel = 'Due date *';
  static const dueDateHint = 'Pick a date';
  static const dueTimeLabel = 'Time *';
  static const dueTimeHint = 'Pick a time';
  static const detailsFieldLabel = 'Details (optional)';
  static const detailsHint = 'Topics, room, instructions';
  static const sourceFieldLabel = 'Source (optional)';
  static const sourceHint = 'Where did you see this?';
  static const saveUpdate = 'Save update';
  static const sourceSuggestions = [
    'Google Classroom',
    'WhatsApp group',
    'In class',
    'Notice board',
  ];

  static const titleRequired = 'Add a title (at least 3 characters)';
  static const titleTooLong = 'Keep the title under 80 characters';
  static const subjectRequired = 'Choose a subject';
  static const typeRequired = 'Choose a type';
  static const dateRequired = 'Pick a due date';
  static const timeRequired = 'Pick a time';
  static const detailsTooLong = 'Keep details under 500 characters';
  static const sourceTooLong = 'Keep the source under 60 characters';

  // Messages and actions
  static const updateAdded = 'Update added';
  static const updateSaved = 'Update saved';
  static const updateDeleted = 'Update deleted';
  static const undo = 'Undo';
  static const saveFailed = 'Could not save. Please try again.';
  static const deleteFailed = 'Could not delete. Please try again.';
  static const deleteTitle = 'Delete this update?';
  static const deleteMessage = 'Your classmates will no longer see it.';
  static const cancel = 'Cancel';
  static const delete = 'Delete';
  static const editTooltip = 'Edit';
  static const deleteTooltip = 'Delete';
  static const notOwnerTitle = 'You cannot edit this update';
  static const notOwnerMessage = 'You can only edit updates you added.';

  // Guest mode
  static const guestBanner = 'Demo data. Sign in to see your class.';
  static const guestSheetTitle = 'Sign in to add updates';
  static const guestSheetMessage =
      'Only signed-in classmates can post to the shared planner.';
  static const notNow = 'Not now';

  // Account
  static const account = 'Account';
  static const signOut = 'Sign out';
  static const guestName = 'Guest';
  static const signedIn = 'Signed in';
  static const browsingDemo = 'Browsing demo data';

  // Mark as done (this device only)
  static const markDone = 'Mark as done';
  static const markNotDone = 'Mark as not done';
}
