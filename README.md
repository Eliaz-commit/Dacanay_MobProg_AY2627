# Dacanay_MobProg_AY2627

**Elijah Ashby Dacanay**  
2024-1001244  
INF241

## Lab Activity 0: Discussion

In this activity, I learned how to set up and configure the development environment for mobile application development using Flutter. I also became familiar with the project structure, important files, and folders used in Flutter.

This activity helped me understand the basic tools and configurations needed for future mobile programming activities.

## Lab Activity 1: Discussion

For enhancement 1, I added a picture to the newsfeed. Some posts have a picture and some posts do not. This makes the posts look more like a real social media feed. If the picture is still loading or cannot be shown, the app will show something in its place instead of leaving it broken.

For enhancement 2, I changed the profile icon into a round avatar. It makes the user easier to recognize when looking at the posts. If the profile photo does not load, the first letter of the user’s name will show, so the avatar is not empty.

For enhancement 3, I improved the Like, Comment, and Share buttons. They are arranged evenly, and the number of likes can be seen beside the Like button. This makes the newsfeed easier to look at, especially on a small screen. The buttons are still for display and testing for now, so the full actions can be added later.

In this activity, I learned that small changes like pictures, avatars, and buttons can make the app look more complete. I also learned to check how the newsfeed looks when a post has no picture or when an online photo does not load.

## Lab Activity 2: Discussion

For the posts, I did not copy and paste the NewsFeedCard ten times. I made a list of post data where each post has a name, the text, the number of likes, the date, and whether it has a photo or not. The newsfeed uses ListView.builder to turn each item in the list into a card, so adding a new post only means adding one more item to the list.

For the notifications, I used ListView.separated to show 20 notifications with a divider between them. All of them use the same "Test" profile, and only the post number and description change. ListView only builds the items that are on the screen, so the list scrolls smoothly even with many items.

For enhancement 1, every post now has its own number of likes and its own date. Six posts have a photo and four have no picture. If a photo cannot load, a placeholder box shows in its place so the post does not look broken.

For enhancement 2, the AppBar title changes depending on the tab. It shows the app name on the Home tab and "Notifications" on the Notifications tab.

For enhancement 3, I added a Profile item to the bottom navigation bar, so it now has Home, Notifications, and Profile. The Profile button is only an icon for now and does not open a page yet.

For enhancement 4, I changed the app name to Elibook. It shows in the AppBar and as the app name on the phone.

For enhancement 5, I changed the color palette in constants.dart to forest green. The buttons, avatars, placeholder box, and the app theme now use these colors.

One challenge was that the notification code from the activity imported a file called custom_font.dart, but my project uses custom_text.dart, so I fixed the import. Another problem was that the sample put the notifications inside a Column, which overflows when there are 20 items, so I changed it to a ListView so it can scroll. I also had to add the notifications page to the PageView, because before this the Notifications tab was highlighted but still showed the newsfeed.

## Lab Activity 3: Discussion

I added a Profile screen to the existing Home, Notifications, and Profile navigation. It shows my name, follower and following counts, and Posts, About, and Photos tabs. The Posts tab reuses the same PostCard widget as the newsfeed. I also renamed the old notification widget to CustomInfo and reused it for the About tab. A CustomButton widget keeps the Follow and Message buttons consistent, and provider manages the Follow button state.

I made one MediaImage widget handle both bundled assets and online images. The newsfeed, notifications, profile posts, and photo grid can now use either source. When an image path is empty or an image cannot load, it shows a fallback instead of a broken image. The Photos tab uses GridView to arrange pictures in two columns.

The main challenge was fitting a scrolling profile header and three scrollable tabs inside the app's existing navigation. I used NestedScrollView with a pinned tab bar so the header can scroll away while each tab keeps its own list or grid. I also added the local image to pubspec.yaml so Flutter can display it from the app bundle.

## Lab Activity 4A: Discussion

I added a DetailScreen for this activity. When I click a post or notification, it opens the details. It shows the name, date, caption, picture, and likes of the selected post.

For enhancement 1, I made PostCard clickable. Posts use a named route with Navigator.pushNamed. The route uses the named constructor DetailScreen.fromArguments. Notifications use an unnamed route with Navigator.push and MaterialPageRoute. It uses the unnamed constructor DetailScreen. Both ways open the same screen and pass the data to it.

For enhancement 2, I changed the widget name to CustomInformation. Notifications now show a profile picture. If there is no picture or it cannot load, a person icon shows instead. I also reuse this widget in the Profile About tab.

For enhancement 3, I changed Like into a toggle. First click adds one like, and next click removes it. The button changes its look when liked. The post card and detail screen also keep the same like state when I go back. Likes are not saved after restarting the app.

I also added meme pictures and captions, and kept the donkey. I learned how to use both routes and constructors while reusing the same screen. Comment and Share are still placeholders.
