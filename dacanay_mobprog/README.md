## Lab Activity 3: Discussion

In this activity, I added the Profile screen. It shows my name, followers, following, and the Posts, About, and Photos tabs. I used the same PostCard from the newsfeed for my profile posts so I do not need to repeat the code. I also renamed the old notification widget to CustomInfo and used it again in the About tab. For the Follow and Message buttons, I used CustomButton. The Follow button uses provider to change between Follow and Following.

For the pictures, I used MediaImage so it can show pictures from the assets folder or from an online link. I used it in the newsfeed, notifications, and profile. If the picture is empty or cannot load, it shows a letter or icon instead. I also used GridView for the Photos tab so the pictures are in two columns.

One challenge for me was how to make the profile header and the tabs scroll properly. I used NestedScrollView so the header can scroll up and the tab bar stays on top. Each tab also has its own list or grid.
