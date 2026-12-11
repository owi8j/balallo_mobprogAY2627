# balallo_mobprog

A new Flutter project.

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
