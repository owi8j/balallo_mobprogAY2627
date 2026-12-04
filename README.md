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
