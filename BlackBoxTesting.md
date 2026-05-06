# **TESTING.md**

## **Team Member 1 - Austin Crenshaw**

### **User Story Under Test**

**Issue #12** - As a player I want to have boss collectibles on each stage so that rhe final boss isn't immediately available and has to be earned.

**Acceptance Criteria:**

- Objects need to despawn after collection.
- Door needs to unlock after all 3 keys are found.
- Door needs to remain locked before all 3 keys are found
- No duplicate keys spawn per stage.
- NPC assisted progression despawns the associated key.

### **Test Cases**

| **Field**       | **Details**                                                                                            |
| --------------- | ------------------------------------------------------------------------------------------------------ |
| **TC-01**       | Despawn key on player collision.                                                                       |
| Preconditions   | Player has not collected the key associated with the stage.                                            |
| Steps           | 1\. Key spawns<br><br>2\. Player finds key<br><br>3\. Player collides with key<br><br>4\. Key despawns |
| Expected Result | Key despawns on player collision.                                                                      |
| Actual Result   | Key despawned on player collision                                                                      |
| **Pass / Fail** | **Pass**                                                                                               |

| **Field**       | **Details**                                                                                                                                                      |
| --------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **TC-02**       | 3 Boss keys collected unlock boss door.                                                                                                                          |
| Preconditions   | User collected all 3 keys                                                                                                                                        |
| Steps           | 1\. User collects key 1<br><br>2\. User collects key 2<br><br>3\. User collects key 3<br><br>4\. User collides with boss door<br><br>5\. Player enters boss room |
| Expected Result | Player is allowed access into boss room.                                                                                                                         |
| Actual Result   | Player is allowed access into boss room.                                                                                                                         |
| **Pass / Fail** | **Pass**                                                                                                                                                         |

| **Field**            | **Details**                                                                                                                                                                                                           |
| -------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **TC-03 (negative)** | Player is not allowed into boss room without 3 boss keys.                                                                                                                                                             |
| Preconditions        | Player arrives at boss room without collecting all 3 boss keys.                                                                                                                                                       |
| Steps                | 1\. Player enters stage 2<br><br>2\. Player enters stage 3<br><br>3\. Player collides with boss door<br><br>4\. Player is not allowed entry into boss room<br><br>5\. Player is notified they need to collect 3 keys. |
| Expected Result      | Player collides with door and receives pop up to collect 3 keys                                                                                                                                                       |
| Actual Result        | Player received pop up to collect 3 keys                                                                                                                                                                              |
| **Pass / Fail**      | **Pass**                                                                                                                                                                                                              |

| **Field**       | **Details**                                                                                                                             |
| --------------- | --------------------------------------------------------------------------------------------------------------------------------------- |
| **TC-04**       | Player getting key given to them by NPC despawns key on the map                                                                         |
| Preconditions   | Player has not found key and interacts with NPC that gives them the key after NPC conditions are met.                                   |
| Steps           | 1\. Player interacts with NPC<br><br>2\. Player completes NPC objective<br><br>3\. Player receives key<br><br>4\. Key despawns from map |
| Expected Result | Player key counter increases by 1 and key despawns from map                                                                             |
| Actual Result   | Key counter increases by 1 and key is removed from map.                                                                                 |
| **Pass / Fail** | **Pass**                                                                                                                                |


| **Field**               | **Details**                                                                                                                                                               |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **TC-06** _(Edge Case)_ | Player tries to refresh stage through eleaving and reentering to respaawn key                                                                                             |
| Preconditions           | User has already collected key from stage                                                                                                                                 |
| Steps                   | 1\. Player finds and collects key<br><br>2\. Player leaves stage whether through exiting stage, leaving to main menu, or entering combat<br><br>3\. Player reenters stage |
| Expected Result         | Player should not find a second key on stage                                                                                                                              |
| Actual Result           | No new key respawned on stage and player does not gain a new key                                                                                                          |
| **Pass / Fail**         | **Pass**                                                                                                                                                                  |

# William Cao (Team Member 5) User Story

# New Game Button

\*\*Issue 56#\*\* Re-function the new game obj to enter the first stage. It also provides a save file if there's none. And if there is, a popup will ask the user if they want to override the save.

- Player stats a new game and if there's no save file, a new game is created
- Player declines the pop up, then it returns to main menu, if accepted, go to new game
- If a player logs off the game without saving and log inning back into the game, it should not show a pop-up override pop up.
- Player didn't save, pop up shouldn't show up.
- Player progressed further left and pressed the new game and it will prompt user to prevent accidents
- Player saves game in pause menu, and returns to main menu to play if they press new game and pop up will appear

| Field               | Details                                                                                         |
| ------------------- | ----------------------------------------------------------------------------------------------- |
| \*\*TC-01\*\*       | Player runs the game first time no popup                                                        |
| Preconditions       | Player just launched the application                                                            |
| Steps               | 1. Enter the Game by clicking on the application &lt;br&gt; 2. Click new game button &lt;br&gt; |
| Expected Result     | Game starts without any popups besides the tutorial                                             |
| Actual Result       | worked as intended                                                                              |
| \*\*Pass / Fail\*\* | \*\*Pass\*\*                                                                                    |

| Field | Details |

| --- | --- |

|\*\*TC-02\*\* | Player has a previous save, wants to press new game, a popup will show to interact with the screen to notify they might delete their save | Precondition| Player needs to have a previous save file |Steps | 1. press the new game button &lt;br&gt; 2. a screen pop up will show to players &lt;br&gt; 3. ask to press yes or no to override the previous save file &lt;br&gt; 4. enter the new screen &lt;br&gt; | Expected Result | game works as intended and player enters the game| Actual Result| works as said | Pass/Fail | Pass|

|Field|Details|

|--|--|

|\*\*TC-03\*\* | Player logs off the game with a save file, pop up should show for the old save | precondition | player quits the game after the save game | Steps | 1. launch the game &lt;br&gt; 2. click new game &lt;br&gt; |  
Expected Result | Game starts on a new save file | Actual result | work as intended | Pass/Fail | Pass|

|Field|Details|

|--|--|

|\*\*TC-04\*\*| player just plays leaves the game and tries to load game, should not be able to play | precondition | player as played and not saved | Steps| 1. play the game &lt;br&gt; 2. leave the game without saving &lt;br&gt; 3. open the game again &lt;br&gt; 4. press load game &lt;br&gt; | Expected Result Game does not produce a load file from anywhere | Actual Result | Game Plays but there's no popup to notify if user has a save or not|Pass/ Fails|\*\*fail\*\*|

| Field               | Details                                                                         |
| ------------------- | ------------------------------------------------------------------------------- |
| \*\*TC-05\*\*       | Exit will warn you of not saving                                                |
| Preconditions       | User played a little already                                                    |
| Steps               | 1.play the game &lt;br&gt; 2. exit game &lt;br&gt;                              |
| Expected Result     | Player should get a warning from the game that they are leaving without a save. |
| Actual Result       | Player leaves without a popup to warn them.                                     |
| \*\*Pass / Fail\*\* | \*\*Fail\*\*                                                                    |

| Field           | Details                                                                                                                       |
| --------------- | ----------------------------------------------------------------------------------------------------------------------------- | ------------------- | ------------ |
| \*\*TC-06\*\*   | Player saves a game mid gameplay and returns to it                                                                            |
| Preconditions   | has played the game and in middle of a gameplay                                                                               |
| Steps           | 1. access the pause menu. &lt;br&gt; 2.Press save game &lt;br&gt; 3. Exit to main menu &lt;br&gt; 4. press new game&lt;br&gt; |                     |
| Expected Result | User should see the pop up for overriding the save file.                                                                      |
| Actual Result   | It does show up                                                                                                               | \*\*Pass / Fail\*\* | \*\*Pass\*\* |

\## Team Member 2 - Jonathon Krajeski  
<br/>\### Combat Class Charge  
<br/>\*\*Issue #32\*\* - \* As a player I want to be able to charge my ENG so that i can perform more actions on my next turn. \*  
<br/>\*\*Acceptance Criteria:\*\*

- Energy regenerates every turn
- Attack costs energy
- Pressing action button adds to the queue
- End turn makes the queue do all the actions
- The queue is visible
- Player can charge if there is nothing in the queue

\---  
<br/>\### Test Cases  
<br/>| Field | Details |  
|---|---|  
| \*\*TC-01\*\* | Energy regenerates after turn is over |  
| Preconditions | User is in combat and their turn is up. |  
| Steps | 1. Open Game and start from previous save or new game. &lt;br&gt; 2. Enter combat &lt;br&gt; 3. Cause energy to go down by either attacking or recovering and ending turn. &lt;br&gt; 4. End turn. &lt;br&gt; |  
| Expected Result | Energy should go down for each action and back up based on current class stats. |  
| Actual Result | Energy is taken away but is not added at the end of the turn.|  
| \*\*Pass / Fail\*\* | \*\*Fail\*\* |  
<br/>\---  
<br/>| Field | Details |  
|---|---|  
| \*\*TC-02\*\* | Attack costs energy|  
| Preconditions | User is in combat and it is their turn|  
| Steps | 1. Open Game and start from previous save or new game. &lt;br&gt; 2. Enter combat &lt;br&gt; 3. add attack or multiple to queue &lt;br&gt; 4. End turn|  
| Expected Result | Energy will be decreased by the amount of attacks |  
| Actual Result | Energy is decreased the appropriate amount |  
| \*\*Pass / Fail\*\* | \*\*Pass\*\* |

\---

| Field               | Details                                                                                                                         |
| ------------------- | ------------------------------------------------------------------------------------------------------------------------------- |
| \*\*TC-03\*\*       | Pressing action button adds action to the queue                                                                                 |
| Preconditions       | Player is in combat and it is their turn                                                                                        |
| Steps               | 1. Open Game and start from previous save or new game. &lt;br&gt; 2. Enter combat &lt;br&gt; 3. add attack and recover to queue |
| Expected Result     | The attacks and recovers will be in the queue                                                                                   |
| Actual Result       | The attacks and recovers are in the queue                                                                                       |
| \*\*Pass / Fail\*\* | \*\*Pass\*\*                                                                                                                    |

\---

| Field               | Details                                                                                                                                               |
| ------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| \*\*TC-04\*\*       | End turn makes the queue do all the actions                                                                                                           |
| Preconditions       | Player is in combat and it is their turn                                                                                                              |
| Steps               | 1. Open Game and start from previous save or new game. &lt;br&gt; 2. Enter combat &lt;br&gt; 3. add multiple actions to queue.&lt;br&gt; 4. end turn. |
| Expected Result     | All queued actions will execute in order                                                                                                              |
| Actual Result       | All queued actions execute in order                                                                                                                   |
| \*\*Pass / Fail\*\* | \*\*Pass\*\*                                                                                                                                          |

\---

| Field               | Details                                                                                                                       |
| ------------------- | ----------------------------------------------------------------------------------------------------------------------------- |
| \*\*TC-05\*\*       | The queue is visible                                                                                                          |
| Preconditions       | Player is in combat and it is their turn                                                                                      |
| Steps               | 1. Open Game and start from previous save or new game. &lt;br&gt; 2. Enter combat &lt;br&gt; 3. add multiple actions to queue |
| Expected Result     | The queue is visible to the player when it is populated                                                                       |
| Actual Result       | The queue is visible and updates correctly                                                                                    |
| \*\*Pass / Fail\*\* | \*\*Pass\*\*                                                                                                                  |

\---

| Field               | Details                                                                                                                 |
| ------------------- | ----------------------------------------------------------------------------------------------------------------------- |
| \*\*TC-06\*\*       | Player can charge if there is nothing in the queue                                                                      |
| Preconditions       | Player is in combat and it is their turn                                                                                |
| Steps               | 1. Open Game and start from previous save or new game. &lt;br&gt; 2. Enter combat &lt;br&gt; 3. press the charge button |
| Expected Result     | Player is able to charge when the queue is empty                                                                        |
| Actual Result       | Player is able to charge when the queue is empty                                                                        |
| \*\*Pass / Fail\*\* | \*\*Pass\*\*                                                                                                            |

\---

| Field                       | Details                                                                                                                                                    |
| --------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- |
| \*\*TC-07\*\*(\*Negative\*) | Player cant charge if there is something in the queue                                                                                                      |
| Preconditions               | Player is in combat and it is their turn                                                                                                                   |
| Steps                       | 1. Open Game and start from previous save or new game. &lt;br&gt; 2. Enter combat &lt;br&gt; 3. add action to the queue &lt;br&gt; press the charge button |
| Expected Result             | The charge button is greyed out and not pressable                                                                                                          |

| Actual Result | The charge button is greyed out and not pressable |  
| \*\*Pass / Fail\*\* | \*\*Pass\*\* |

| Field                        | Details                                                                                                                                     |
| ---------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------- |
| \*\*TC-08\*\*(\*Edge Case\*) | When energy is maxed, energy will not be overfilled                                                                                         |
| Preconditions                | Energy should be at max in combat                                                                                                           |
| Steps                        | 1. Open Game and start from previous save or new game. &lt;br&gt; 2.Enter combat &lt;br&gt; 3.press the charge button while energy is maxed |
| Expected Result              | Energy remains at max, and does not increase and ends turn                                                                                  |

| Actual Result | Energy remains at max, and does not increase and ends turn |  
| \*\*Pass / Fail\*\* | \*\*Pass\*\* |

\## Jovani Rivera-Hernandez (Team Member 3)

\### User Story Under Test

\*\*Issue #19\*\* - \*Accessing Pause Screen\*

\*\*Acceptance Criteria:\*\*

\- Pressing the \`ESC\` key during gameplay opens the pause screen.

\- Gameplay freezes while the pause screen is open.

\- Pressing \`ESC\` on UI screens like the main menu or pause menu does not reopen the pause screen.

\---

\### Test Cases

| Field | Details |

|---|---|

| \*\*TC-01\*\* | Open pause screen during gameplay |

| Preconditions | Player is currently in a gameplay room/map or combat screen |

| Steps | 1. Start the game &lt;br&gt; 2. Enter a gameplay area &lt;br&gt; 3. Press the \`ESC\` key |

| Expected Result | The pause screen appears and gameplay freezes |

| Actual Result | The pause screen appeared and gameplay stopped while paused |

| \*\*Pass / Fail\*\* | \*\*Pass\*\* |

\---

| Field | Details |

|---|---|

| \*\*TC-02\*\* \*(Negative)\* | Press ESC while already on a UI screen |

| Preconditions | Player is currently on the main menu or already inside the pause menu |

| Steps | 1. Open the main menu or pause menu &lt;br&gt; 2. Press the \`ESC\` key |

| Expected Result | The pause screen does not open again and the input is ignored |

| Actual Result | The pause screen did not reopen and the input was ignored |

| \*\*Pass / Fail\*\* | \*\*Pass\*\* |

\---

\### User Story Under Test

\*\*Issue #20\*\* - \*Opening Settings from Pause Screen\*

\*\*Acceptance Criteria:\*\*

\- The settings page can be opened from the pause screen.

\- The player can access settings while gameplay is paused.

\- Settings cannot open if another pause menu pop-up is already active.

\---

\### Test Cases

| Field | Details |

|---|---|

| \*\*TC-03\*\* | Open settings from pause menu |

| Preconditions | Player is currently in the pause menu |

| Steps | 1. Pause the game &lt;br&gt; 2. Click the settings option |

| Expected Result | The settings page opens from the pause menu |

| Actual Result | The settings page opened successfully |

| \*\*Pass / Fail\*\* | \*\*Pass\*\* |

\---

| Field | Details |

|---|---|

| \*\*TC-04\*\* \*(Negative)\* | Try to open settings while another pop-up is active |

| Preconditions | Player is in the pause menu and a pop-up is currently open |

| Steps | 1. Open the pause menu &lt;br&gt; 2. Open a pause menu pop-up &lt;br&gt; 3. Click the settings option |

| Expected Result | The settings page does not open until the pop-up is closed |

| Actual Result | The settings input was ignored while the pop-up was open |

| \*\*Pass / Fail\*\* | \*\*Pass\*\* |

\---

\### User Story Under Test

\*\*Issue\*\* - \*Text Tutorial When Starting Game\*

\*\*Acceptance Criteria:\*\*

\- A tutorial appears when the player starts a new game.

\- The tutorial does not appear when the player loads a saved game after passing the tutorial.

\---

\### Test Cases

| Field | Details |

|---|---|

| \*\*TC-05\*\* | Show tutorial when starting a new game |

| Preconditions | Player is on the main menu and chooses to start a new game |

| Steps | 1. Launch the game &lt;br&gt; 2. Select New Game &lt;br&gt; 3. Load into the game |

| Expected Result | A text tutorial appears for the player |

| Actual Result | The tutorial text appeared when starting a new game |

| \*\*Pass / Fail\*\* | \*\*Pass\*\* |

\---

| Field | Details |

|---|---|

| \*\*TC-06\*\* \*(Negative)\* | Do not show tutorial when loading a saved game |

| Preconditions | Player has already completed or passed the tutorial section |

| Steps | 1. Launch the game &lt;br&gt; 2. Select Load Game &lt;br&gt; 3. Load into the saved game |

| Expected Result | The tutorial does not appear |

| Actual Result | The tutorial did not appear when loading the saved game |

| \*\*Pass / Fail\*\* | \*\*Pass\*\* |

\## Team Member 4 - Shane Gilchrist

\### User Story Under Test

\*\*Issue #108\*\* - \*As a player, I want achievements to be unlockable through all stages so that I can feel rewarded with my progress, and a functional achievements page to track progress.\*

\*\*Acceptance Criteria:\*\*

- Completing an achievement during gameplay and when it is locked immedately unlocks the achievement.
- Completing an achievement during gameplay and when it is unlocked does nothing, achievement stays unlocked.\\
- If in the achievements page and the achievement is locked, the achievement bar will have no icon or description, only a title
- If the user completes an achievement, in the achievements page, the unlocked achievement will display the title, icon, and description

\---

\### Test Cases

|Field | Details |

|---|---|

|\*\*TC-01\*\*| Go to the achievements page at start of game with no achievements unlocked |

| Preconditions | No save data exists of the user having completed achievements |

| Steps | 1. At game start, in main menu, left click the achievement box &lt;br&gt; 2. Click/drag, scroll, or click drag sidebar to view all achievements. |

| Expected Result | Player can view entire achievement list by scrolling functionality. All achievements include only a title, and "?" icon; no description available. |

| Actual Result | Clicking the achievement box in main menu brings up achievements menu. Can scroll, click drag, and utilize sidebar to scroll to end of list. At start, all parts of achievement besides title are hidden. |

| \*\*Pass / Fail \*\* | \*\*Pass\*\* |

\---

| Field | Details |

|---|---|

| \*\*TC-02\*\* | Complete half the achievements, and check the achievements page for unlock of those specific achievements |

| Preconditions | No achievements are yet unlocked during whatever stage of game |

| Steps | 1. Start new game or load game with no completed achievements &lt;br&gt; 2. Grab first key from stage 1 and enter stage 2 &lt;br&gt; 3. During any time, enter and complete combat by killing at least 1 enemy. &lt;br&gt; 4. Exit to main menu and select the achievements page to display the first three achievements as unlocked. |

| Expected Result | Player can see the title, icon, and description of the 1<sup>st</sup>, 2<sup>nd</sup>, and 3<sup>rd</sup> achievements inside of the achievements page after completing these achievements in game. |

| Actual Results | Player can see the title, icon, and description of the second and third achievement, but the first still appears locked. The last two are locked as well.

| \*\*Pass / Fail \*\* | \*\*Fail\*\* |

\---

| Field | Details |

|---|---|

| \*\* TC-03\*\* | Complete all achievements, and ensure all appear will full details in the achievements page. |

| Preconditions | All achievements must be locked. |

| Steps | 1. Start new game or load game with no completed achievements &lt;br&gt; 2. Grab first key from stage 1 and enter stage 2 &lt;br&gt; 3. Pick up/walk over all Mage class items in stage 2 &lt;br&gt; 4. Pick up mushroom key, enter stage 3, pick up last key &lt;br&gt; 5. Enter boss room and walk up to boss to enter final fight &lt;br&gt; 6. Defeat the final boss &lt;br&gt; 7. During any time, enter and complete combat by killing at least 1 enemy. &lt;br&gt; 8. Exit to main menu and select the achievements page to display all achievements as unlocked. |

| Expected Results | After completing all tasks, entering the achievements page will show all the achievements in their unlocked state, displaying the title, icon, and description corresponding to the specific achievement. |

| Actual Results | After entering the achievement menu after completeing all tasks, all achievements show the title, icon, and description of achievement besides the first achievement which still appear locked. |

| \*\*Pass / Fail \*\* | \*\*Fail\*\* |

\---

| Field | Details |

|---|---|

| \*\* TC-04\*\* | The player can access the achievements page from the pause menu. |

| Preconditions | The user must be in a current game, either stage 1,2,3,4 or any combat stage. |

| Steps | 1. User presses the esc key to pause the game during gameplay &lt;br&gt; 2. Left click on the achievements box icon in the pause window |

| Expected Results | Selecting the achievements box in the pause screen enters the achievements page |

| Actual Results | Left clicking the achievements box on the pause window enters the achievement page room with all individual achievement boxes showing in the list.

| \*\*Pass / Fail \*\* | \*\*Pass\*\* |

\---

| Field | Details |

|---|---|

| \*\* TC-05\*\* | When a player completes any number of achievements, starting a new game will reset those achievements back to their locked state. |

| Preconditions | All achievements must be unlocked; For the sake of the project current version, we can exclude the first achievement. |

| Steps | 1. If in the game, return to the main menu. &lt;br&gt; 2. In the main menu, left click on new game &lt;br&gt; 3. When the popup appears, left click yes to start a new game &lt;br&gt; 4. In the new game, close the tutorial window and press esc to pause &lt;br&gt; 5. Select achievements in the pause screen to see if achievements are all set back to locked |

| Expected Results | After all achievements are unlocked, and game progress is reset by selecting new game. Entering the achievements page will show all achievements are locked.

| Actual Results | After starting a new game and entering the achievements page after achievements have been unlocked, they are reset to locked.

| \*\*Pass / Fail \*\* | \*\*Pass\*\* |

\---

| Field | Details |

|---|---|

| \*\* TC-05\*\* | Selecting the back button in the achievements page will always return the player to the previous room, and in the previous state the player was in during gameplay. |

| Preconditions | Must be at any point in the game or in a room which can access the achievements page; If in gameplay, user must pause to enter the achievement page. |

| Steps | 1. If in gameplay, user esc's to pause &lt;br&gt; 2. Left click to enter the achievements page &lt;br&gt; 3. In the achievements page, left click the back button |

| Expected Results | After selecting the back button, the user is automatically returned to the previous room. If they are at any stage during gameplay, they are returned to the exact location in the stage with the same player stats/item collects. |

| Actual Results | After selecting the back button, the user is returned to the first stage (the stage the user was in before pausing), they are returned to the exact position in the stage, with the same stats, items collected, and progress completed during the pause.

| \*\*Pass / Fail \*\* | \*\*Pass\*\* |
