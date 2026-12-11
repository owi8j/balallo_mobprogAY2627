# balallo_mobprog

A new Flutter project.

### Balallo, Khloe F.

### 2024-1009571

### INF241

## Lab Activity 2: discussion

To implement the 10 posts and 20 notifications efficiently, I organized the data into structured models (`PostData` and `NotificationEntry`) and rendered them using scrollable list builders (`ListView.builder` and `ListView.separated`) paired with reusable widgets (`NewsFeedCard` and `NotificationItem`)[cite: 2, 3]. Using list builders avoids duplicating repetitive widget code and keeps scrolling smooth, while `flutter_screenutil` helps keep font sizes, spacing, and card dimensions responsive across different screen sizes.

I accomplished the enhancements by expanding the feed to 10 posts and the notification list to 20 items, adding dynamic fields to each post for reaction or like counts, post dates, and optional image placeholders. In `HomeScreen`, I tracked the selected tab index to update the `AppBar` title dynamically and added extra `BottomNavigationBarItem` entries with `BottomNavigationBarType.fixed` so users can switch cleanly between views[cite: 5]. I also gave the app its own social media name and customized the color palette in `constants.dart`.

One of the main challenges I faced was fixing broken relative import paths and a leading slash in `main.dart` after reorganizing files inside `balallo_mobprog/lib/`, which I resolved by aligning all imports with `lib/screens/` and `lib/widgets/`[cite: 1, 2, 3]. Another challenge was resolving naming mismatches between `FB_*` constants in `constants.dart` and widget references or class names, which I fixed by standardizing the constant names and matching the widget imports and constructors so the project compiled without errors.

### Balallo, Khloe F.

### 2024-1009571

### INF241

### Lab Activity 3A: discussion

**1. How did you integrate widgets into another screen?**

I integrated reusable widgets into different screens to make the application more organized and maintainable. I reused the `PostCard` widget in both the News Feed and Profile screens to display posts consistently. I also used the `CustomButton` widget for the buttons on the Profile screen and the `NotificationItem` widget, now renamed to `CustomInfo`, to display notifications. For the Profile screen, I used `DefaultTabController`, `TabBar`, and `TabBarView` to organize the Posts, About, and Photos sections. I also used `GridView.builder` to display the photos in a grid layout.

**2. What challenges did you encounter, and how did you solve them?**

One of the challenges I encountered was organizing and reusing existing widgets while maintaining the functionality of the application. I also needed to make sure that image assets were displayed correctly and that the widgets could handle both asset images and network images. I addressed these challenges by updating the widget files, correcting their imports and references, and adding fallback icons for empty or unavailable images. I also tested the application using the Android emulator to check the layouts and functionality of each screen.

**3. What did you learn from this activity?**

Through this activity, I learned how Flutter layout widgets can be combined to create an organized and functional user interface. I also understood the importance of code reusability because using reusable widgets reduces repeated code and makes future updates easier. Overall, this activity helped me improve my understanding of Flutter widget integration and screen layout development.

### Balallo, Khloe F.

### 2024-1009571

### INF241

## Lab Activity 4A: discussion

**1. How did you make the PostCard clickable and display the detail screen?**

I added an optional `onTap` callback to the reusable `PostCard` widget and wrapped its content with an `InkWell`. In the News Feed screen, I passed an `onTap` function that opens `DetailScreen` and sends the selected post's username, content, date, like count, profile image, and post image through its constructor. This allows the same PostCard to display different post details when selected.

**2. How did you revise the notification profile icon?**

I revised the notification widget in `custom_info.dart` and renamed its class to `CustomInformation`, as required. The widget displays the available profile image and uses a person icon as a fallback when the image path is empty or the image cannot be loaded.

**3. How did you make the like count increment on DetailScreen?**

I implemented `DetailScreen` as a `StatefulWidget` and initialized its like count using the selected post's existing number of likes. When the Like button is pressed, `setState()` increments the count and refreshes the displayed number immediately.

**4. What did you learn from this activity?**

This activity helped me understand how to make reusable Flutter widgets interactive, pass data between screens using constructors, and update a screen dynamically using `StatefulWidget` and `setState()`. It also reinforced the importance of using image fallbacks so the interface remains consistent when a profile image is unavailable.
