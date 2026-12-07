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
}
