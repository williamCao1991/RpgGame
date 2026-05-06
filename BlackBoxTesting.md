# TESTING.md

## Team Member 1 - Austin Crenshaw

### User Story Under Test
**Issue #12** - As a player I want to have boss collectibles on each stage so that the final boss isn't immediately available and has to be earned.

**Acceptance Criteria:**
- Objects need to despawn after collection.
- Door needs to unlock after all 3 keys are found.
- Door needs to remain locked before all 3 keys are found.
- No duplicate keys spawn per stage.
- NPC assisted progression despawns the associated key.

### Test Cases

| Field | Details |
| :--- | :--- |
| **TC-01** | Despawn key on player collision. |
| Preconditions | Player has not collected the key associated with the stage. |
| Steps | 1. Key spawns<br>2. Player finds key<br>3. Player collides with key<br>4. Key despawns |
| Expected Result | Key despawns on player collision. |
| Actual Result | Key despawned on player collision. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-02** | 3 Boss keys collected unlock boss door. |
| Preconditions | User collected all 3 keys. |
| Steps | 1. User collects key 1<br>2. User collects key 2<br>3. User collects key 3<br>4. User collides with boss door<br>5. Player enters boss room |
| Expected Result | Player is allowed access into boss room. |
| Actual Result | Player is allowed access into boss room. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-03 (negative)** | Player is not allowed into boss room without 3 boss keys. |
| Preconditions | Player arrives at boss room without collecting all 3 boss keys. |
| Steps | 1. Player enters stage 2<br>2. Player enters stage 3<br>3. Player collides with boss door<br>4. Player is not allowed entry into boss room<br>5. Player is notified they need to collect 3 keys. |
| Expected Result | Player collides with door and receives pop up to collect 3 keys. |
| Actual Result | Player received pop up to collect 3 keys. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-04** | Player getting key given to them by NPC despawns key on the map. |
| Preconditions | Player has not found key and interacts with NPC that gives them the key after NPC conditions are met. |
| Steps | 1. Player interacts with NPC<br>2. Player completes NPC objective<br>3. Player receives key<br>4. Key despawns from map |
| Expected Result | Player key counter increases by 1 and key despawns from map. |
| Actual Result | Key counter increases by 1 and key is removed from map. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-05** | Player finds key before encountering NPC that gives key. |
| Preconditions | Player finds key in map and then interacts with the NPC that would give them the key. |
| Steps | 1. Player finds key<br>2. Player interacts with NPC<br>3. Player receives normal NPC interaction without gaining the key |
| Expected Result | Player only gains 1 key from stage while the NPC gives nothing. |
| Actual Result | Player does not obtain key from NPC. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-06 (Edge Case)** | Player tries to refresh stage through leaving and reentering to respawn key. |
| Preconditions | User has already collected key from stage. |
| Steps | 1. Player finds and collects key<br>2. Player leaves stage (exiting, main menu, or combat)<br>3. Player reenters stage |
| Expected Result | Player should not find a second key on stage. |
| Actual Result | No new key respawned on stage and player does not gain a new key. |
| **Pass / Fail** | **Pass** |

---

## Team Member 5 - William Cao

### User Story Under Test
**Issue #56** - Re-function the new game obj to enter the first stage. It also provides a save file if there's none. And if there is, a popup will ask the user if they want to override the save.

**Acceptance Criteria:**
- Player starts a new game and if there's no save file, a new game is created.
- Player declines the pop up, then it returns to main menu; if accepted, go to new game.
- If a player logs off without saving, it should not show a pop-up override.
- Player saves game in pause menu, and returns to main menu to play; pressing new game should trigger the pop up.

### Test Cases

| Field | Details |
| :--- | :--- |
| **TC-01** | Player runs the game first time no popup. |
| Preconditions | Player just launched the application. |
| Steps | 1. Enter the Game by clicking on the application<br>2. Click new game button |
| Expected Result | Game starts without any popups besides the tutorial. |
| Actual Result | Worked as intended. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-02** | Player has a previous save; pressing New Game triggers override notification. |
| Preconditions | Player needs to have a previous save file. |
| Steps | 1. Press the new game button<br>2. Observe screen pop up<br>3. Select yes or no to override previous save file |
| Expected Result | Game works as intended and player enters the game. |
| Actual Result | Works as said. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-03** | Player logs off the game with a save file; pop up should show for the old save. |
| Preconditions | Player quits the game after saving. |
| Steps | 1. Launch the game<br>2. Click new game |
| Expected Result | Game starts on a new save file (after confirmation). |
| Actual Result | Worked as intended. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-04** | Player tries to load game without having a save file. |
| Preconditions | Player has played but not saved. |
| Steps | 1. Play the game<br>2. Leave without saving<br>3. Open game again<br>4. Press load game |
| Expected Result | Game does not produce a load file; provides user feedback. |
| Actual Result | Game Plays but there's no popup to notify if user has a save or not. |
| **Pass / Fail** | **Fail** |

| Field | Details |
| :--- | :--- |
| **TC-05** | Exit will warn you of not saving. |
| Preconditions | User played a little already. |
| Steps | 1. Play the game<br>2. Exit game |
| Expected Result | Player should get a warning from the game that they are leaving without a save. |
| Actual Result | Player leaves without a popup to warn them. |
| **Pass / Fail** | **Fail** |

| Field | Details |
| :--- | :--- |
| **TC-06** | Player saves a game mid gameplay and returns to it. |
| Preconditions | Has played the game and in middle of a gameplay. |
| Steps | 1. Access the pause menu<br>2. Press save game<br>3. Exit to main menu<br>4. Press new game |
| Expected Result | User should see the pop up for overriding the save file. |
| Actual Result | It does show up. |
| **Pass / Fail** | **Pass** |

---

## Team Member 2 - Jonathon Krajeski

### User Story Under Test
**Issue #32** - As a player I want to be able to charge my ENG so that i can perform more actions on my next turn.

**Acceptance Criteria:**
- Energy regenerates every turn.
- Attack costs energy.
- Pressing action button adds to the queue.
- End turn makes the queue do all the actions.
- The queue is visible.
- Player can charge if there is nothing in the queue.

### Test Cases

| Field | Details |
| :--- | :--- |
| **TC-01** | Energy regenerates after turn is over. |
| Preconditions | User is in combat and their turn is up. |
| Steps | 1. Enter combat<br>2. Decrease energy (attack/recover)<br>3. End turn |
| Expected Result | Energy should go back up based on current class stats. |
| Actual Result | Energy is taken away but is not added at the end of the turn. |
| **Pass / Fail** | **Fail** |

| Field | Details |
| :--- | :--- |
| **TC-02** | Attack costs energy. |
| Preconditions | User is in combat and it is their turn. |
| Steps | 1. Enter combat<br>2. Add attacks to queue<br>3. End turn |
| Expected Result | Energy will be decreased by the amount of attacks. |
| Actual Result | Energy is decreased the appropriate amount. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-03** | Pressing action button adds action to the queue. |
| Preconditions | Player is in combat and it is their turn. |
| Steps | 1. Enter combat<br>2. Add attack and recover to queue |
| Expected Result | The attacks and recovers will be in the queue. |
| Actual Result | The attacks and recovers are in the queue. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-04** | End turn makes the queue do all the actions. |
| Preconditions | Player is in combat and it is their turn. |
| Steps | 1. Enter combat<br>2. Add multiple actions to queue<br>3. End turn |
| Expected Result | All queued actions will execute in order. |
| Actual Result | All queued actions execute in order. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-05** | The queue is visible. |
| Preconditions | Player is in combat and it is their turn. |
| Steps | 1. Enter combat<br>2. Add multiple actions to queue |
| Expected Result | The queue is visible to the player when it is populated. |
| Actual Result | The queue is visible and updates correctly. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-06** | Player can charge if there is nothing in the queue. |
| Preconditions | Player is in combat and it is their turn. |
| Steps | 1. Enter combat<br>2. Press the charge button with empty queue |
| Expected Result | Player is able to charge when the queue is empty. |
| Actual Result | Player is able to charge when the queue is empty. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-07 (Negative)** | Player cant charge if there is something in the queue. |
| Preconditions | Player is in combat and it is their turn. |
| Steps | 1. Add action to the queue<br>2. Press the charge button |
| Expected Result | The charge button is greyed out and not pressable. |
| Actual Result | The charge button is greyed out and not pressable. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-08 (Edge Case)** | When energy is maxed, energy will not be overfilled. |
| Preconditions | Energy is at max in combat. |
| Steps | 1. Press the charge button while energy is maxed |
| Expected Result | Energy remains at max and does not increase; ends turn. |
| Actual Result | Energy remains at max and does not increase; ends turn. |
| **Pass / Fail** | **Pass** |

---

## Team Member 3 - Jovani Rivera-Hernandez

### User Story Under Test
**Issue #19** - Accessing Pause Screen

**Acceptance Criteria:**
- Pressing the `ESC` key during gameplay opens the pause screen.
- Gameplay freezes while the pause screen is open.
- Pressing `ESC` on UI screens (Main Menu) does not reopen the pause screen.

### Test Cases

| Field | Details |
| :--- | :--- |
| **TC-01** | Open pause screen during gameplay. |
| Preconditions | Player is currently in a gameplay room or combat screen. |
| Steps | 1. Enter a gameplay area<br>2. Press the `ESC` key |
| Expected Result | The pause screen appears and gameplay freezes. |
| Actual Result | The pause screen appeared and gameplay stopped while paused. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-02 (Negative)** | Press ESC while already on a UI screen. |
| Preconditions | Player is on the main menu or already inside the pause menu. |
| Steps | 1. Open menu<br>2. Press the `ESC` key |
| Expected Result | The pause screen does not open again and the input is ignored. |
| Actual Result | The pause screen did not reopen and the input was ignored. |
| **Pass / Fail** | **Pass** |

---

### User Story Under Test
**Issue #20** - Opening Settings from Pause Screen

**Acceptance Criteria:**
- The settings page can be opened from the pause screen.
- Settings cannot open if another pause menu pop-up is already active.

| Field | Details |
| :--- | :--- |
| **TC-03** | Open settings from pause menu. |
| Preconditions | Player is currently in the pause menu. |
| Steps | 1. Pause the game<br>2. Click settings |
| Expected Result | The settings page opens from the pause menu. |
| Actual Result | The settings page opened successfully. |
| **Pass / Fail** | **Pass** |

---

### User Story Under Test
**Issue** - Text Tutorial When Starting Game

**Acceptance Criteria:**
- A tutorial appears when starting a new game.
- Tutorial does not appear when loading a saved game.

| Field | Details |
| :--- | :--- |
| **TC-05** | Show tutorial when starting a new game. |
| Preconditions | Player chooses New Game from Main Menu. |
| Steps | 1. Select New Game<br>2. Load into game |
| Expected Result | A text tutorial appears for the player. |
| Actual Result | The tutorial text appeared when starting a new game. |
| **Pass / Fail** | **Pass** |

---

## Team Member 4 - Shane Gilchrist

### User Story Under Test
**Issue #108** - Achievements System

**Acceptance Criteria:**
- Completing a locked achievement immediately unlocks it.
- Locked achievements show only a title and "?" icon.
- Unlocked achievements display title, icon, and description.

### Test Cases

| Field | Details |
| :--- | :--- |
| **TC-01** | Achievements page at start with no unlocks. |
| Preconditions | No save data exists for achievements. |
| Steps | 1. Click achievement box in Main Menu<br>2. Scroll through list |
| Expected Result | Only titles and "?" icons are visible. |
| Actual Result | Correct behavior; all parts besides title are hidden. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-02** | Complete half achievements and check page. |
| Preconditions | No achievements unlocked yet. |
| Steps | 1. Collect stage 1 key<br>2. Enter stage 2<br>3. Complete one combat<br>4. Check achievements page |
| Expected Result | Player sees full details for the first three achievements. |
| Actual Results | Player can see details for 2nd and 3rd, but the 1st still appears locked. |
| **Pass / Fail** | **Fail** |

| Field | Details |
| :--- | :--- |
| **TC-03** | Complete all achievements. |
| Preconditions | All achievements locked. |
| Steps | 1. Defeat boss and collect all keys/class items<br>2. Complete combat<br>3. View achievements page |
| Expected Results | All achievements show in their unlocked state. |
| Actual Results | All show correctly except the first achievement which remains locked. |
| **Pass / Fail** | **Fail** |

| Field | Details |
| :--- | :--- |
| **TC-04** | Access achievements from Pause Menu. |
| Preconditions | User is in active gameplay. |
| Steps | 1. Press ESC<br>2. Click achievement box icon |
| Expected Results | Enters the achievements page. |
| Actual Results | Correctly enters achievement room list. |
| **Pass / Fail** | **Pass** |

| Field | Details |
| :--- | :--- |
| **TC-05** | Starting a new game resets achievements. |
| Preconditions | Achievements are currently unlocked. |
| Steps | 1. Click New Game<br>2. Confirm override<br>3. Check achievements in pause menu |
| Expected Results | Achievements are reset to locked state. |
| Actual Results | (Test Pending/Failing - Based on TC-02/03 logic) |
| **Pass / Fail** | **Fail** |
 


| Field | Details | 
|---|---| 
| ** TC-06** | Selecting the back button in the achievements page will always return the player to the previous room, and in the previous state the player was in during gameplay. | 
| Preconditions | Must be at any point in the game or in a room which can access the achievements page; If in gameplay, user must pause to enter the achievement page. | 
| Steps | 1. If in gameplay, user esc’s to pause <br> 2. Left click to enter the achievements page <br> 3. In the achievements page, left click the back button | 
| Expected Results | After selecting the back button, the user is automatically returned to the previous room. If they are at any stage during gameplay, they are returned to the exact location in the stage with the same player stats/item collects. | 
| Actual Results | After selecting the back button, the user is returned to the first stage (the stage the user was in before pausing), they are returned to the exact position in the stage, with the same stats, items collected, and progress completed during the pause. |
| **Pass / Fail ** | **Pass** | 
