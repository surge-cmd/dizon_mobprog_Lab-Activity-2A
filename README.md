# dizon_mobprog

## Lab Activity 1A: 

### How to integrate Image into `newsfeed_card.dart` and make it dynamic whether a post has an image or not

To integrate an image into `newsfeed_card.dart` and dynamically control whether it renders, `NewsfeedCard` accepts optional parameters (`hasImage` defaulting to `false` and `imagePath` pointing to the asset location). Inside the card's `Column` layout, a helper method (`_buildPostImage()`) checks `hasImage`: when `hasImage` is `true`, it renders an `Image.asset(imagePath, fit: BoxFit.cover, ...)` widget wrapped in `ClipRRect` and `Padding`. When `hasImage` is `false`, it returns `const SizedBox.shrink()`, which takes zero visual space so text-only posts stay compact without empty gaps. Adding an `errorBuilder` to `Image.asset` also prevents layout crashes if a specified asset path is missing or fails to load.

## Lab Activity 2A: 

### How to manage posts and notifications efficiently, and how enhancements, challenges, and solutions were addressed

To manage the 10 posts and 20 notifications efficiently without writing repetitive boilerplate cards by hand, `NewsfeedScreen` and `NotificationScreen` use data models (`PostItem` and `NotificationItem`) paired with `ListView.builder` and `ListView.separated`. This keeps the UI scrollable and modular while separating data from presentation widgets (`NewsfeedCard` and `NotificationWidget`).

For the enhancements:
- **Dynamic posts (10 posts):** Each `PostItem` defines its own like count (`numOfLikes`), `date`, and visual media state (`hasImage` for actual assets or `showImagePlaceholder` for a cross-hatched placeholder box, or neither for text-only posts).
- **Dynamic AppBar title:** `HomeScreen` updates the `AppBar` title based on the active tab (`Facebook` on Home, `Notifications` on Notifications, and `Profile` on Profile).
- **Extra `BottomNavigationBarItem`:** Added a `Profile` tab alongside `Home` and `Notifications` and wired it into `PageView`.
- **Custom app name & color palette:** Renamed the app to `Facebook` and defined custom palette constants (`appPrimary`, `appSecondary`, `appDarkPrimary`, `appLightPrimary`, and `appTextColorWhite`) in `lib/constants.dart`.

**Challenges and solutions:**
- **Overflow / layout spacing in lists and bottom bars:** Adding a third `BottomNavigationBarItem` and longer notification descriptions can cause crowding or overflow on smaller viewports; setting `BottomNavigationBarType.fixed` and using `Expanded` inside `NotificationWidget` keeps text wrapped cleanly and icons evenly spaced.
- **Handling optional images vs. placeholders:** Supporting both real `Image.asset` photos and optional media placeholders without empty boxes when neither is used was solved by centralizing the logic inside `_buildPostImage()` in `NewsfeedCard` and returning `SizedBox.shrink()` when no image or placeholder applies.

## Lab Activity 3A:

### How to integrate the widgets to another screen, and what challenges were encountered and how they were addressed

To integrate the existing widgets into `ProfileScreen`, `PostCard` (formerly `NewsfeedCard`) and `CustomInfo` (formerly `NotificationWidget`) were reused alongside the new `CustomButton` widget inside a `DefaultTabController` and `TabBarView` layout (`Posts`, `About`, and `Photos`). `PostCard` renders profile posts in the **Posts** tab, `CustomInfo` renders structured rows in the **About** tab, and `CustomButton` powers the interactive **Follow** and **Message** actions.

For the enhancements:

* **Profile customization & image fallbacks:** Customized the profile name to `Evan Dizon` and updated `PostCard` and `CustomInfo` to support both asset paths and network URLs (`Image.network` and `Image.asset`) with safe fallbacks when empty or unavailable.
* **Custom followers & following counts:** Updated the profile stats row to display `1.2K` Followers and `340` Following.
* **Reused `PostCard` in `ProfileScreen`:** Built the **Posts** tab using `PostCard` to display profile wall posts consistently with `NewsfeedScreen`.
* **Personalized `About` tab:** Built the **About** tab using `CustomInfo` to showcase education (`BSIT - Mobile and Web Applications`), work experience, and personal interests.
* **Photo gallery with `GridView`:** Built the **Photos** tab using `GridView.builder` to display a responsive 2-column photo grid.

For the challenges and solutions:

* **Asset vs. network images with empty fallbacks:** Avatars and post media across `NewsfeedScreen`, `NotificationScreen`, and `ProfileScreen` can receive network URLs, local asset paths, or empty strings; helper methods check for `http://` or `https://` prefixes to choose between `Image.network` and `Image.asset`, fall back to `CircleAvatar` icons when empty or broken, and return `const SizedBox.shrink()` when no post media is set.
* **Nested scrolling inside `SingleChildScrollView` and `TabBarView`:** Combining a vertical `SingleChildScrollView` with `TabBarView` and a `GridView` can cause unbounded height or scroll conflicts; sizing the `TabBarView` container explicitly and setting `shrinkWrap: true` with `NeverScrollableScrollPhysics` on `GridView.builder` allows the entire profile page to scroll smoothly.