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

I added a DetailScreen to show the selected post's author, date, content, photo, and number of likes. Posts in the newsfeed and Profile tab now open this screen when tapped. Posts without a photo still show their content without leaving an empty image area.

For enhancement 1, I made PostCard clickable using a named route. Navigator.pushNamed opens the registered /detail route and passes the selected post through DetailScreenArguments. The route uses the named constructor DetailScreen.fromArguments to receive that data. Notifications use an unnamed route with Navigator.push and MaterialPageRoute, which creates the screen directly through its unnamed constructor, DetailScreen. This let me use both kinds of routes and both named and unnamed constructors in the same app.

For enhancement 2, I renamed the reusable widget to CustomInformation and updated its uses in Notifications and the Profile About tab. Notifications show a profile image when one is available and a person icon when the image is missing or cannot load. I also added the notification date and passed the selected notification's content, images, and number of likes to the detail screen. The About entries stay informational and do not open a post.

For enhancement 3, I made the Like button toggle using setState. The first click adds my like, and the next click removes it, so repeated clicks switch between the original count and one extra like. The filled thumb and highlighted button show when a post is liked. This works on both PostCard and DetailScreen. Posts pass their current liked state to the detail screen, and a callback keeps the card updated when I go back. Notification details also support the toggle. Likes are kept in the current screen state and are not saved after restarting the app or rebuilding a discarded card or notification detail screen.

I reused MediaImage for the detail screen so local images and online photos use the same fallback handling as the rest of the app. I moved it into its own widget file so the post card, notifications, profile, and detail screen can share it without depending on PostCard for image display. Comment and Share remain placeholders, as in the activity's initial code.
