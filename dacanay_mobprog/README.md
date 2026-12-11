# Lab Activity 4A: Discussion

I added a DetailScreen for this activity. When I click a post or notification, it opens the details. It shows the name, date, caption, picture, and likes of the selected post.

For enhancement 1, I made PostCard clickable. Posts use a named route with Navigator.pushNamed. The route uses the named constructor DetailScreen.fromArguments. Notifications use an unnamed route with Navigator.push and MaterialPageRoute. It uses the unnamed constructor DetailScreen. Both ways open the same screen and pass the data to it.

For enhancement 2, I changed the widget name to CustomInformation. Notifications now show a profile picture. If there is no picture or it cannot load, a person icon shows instead. I also reuse this widget in the Profile About tab.

For enhancement 3, I changed Like into a toggle. First click adds one like, and next click removes it. The button changes its look when liked. The post card and detail screen also keep the same like state when I go back. Likes are not saved after restarting the app.

I also added meme pictures and captions, and kept the donkey. I learned how to use both routes and constructors while reusing the same screen. Comment and Share are still placeholders.

I used AI help for some fixes.
