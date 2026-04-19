function playAudio(musicTrack, soundEffect)
{
    // Play music (loops forever)
    if (musicTrack != -1)
    {
        audio_play_sound(musicTrack, 0, true);
    }

    // Play sound effect (plays once)
    if (soundEffect != -1)
    {
        audio_play_sound(soundEffect, 1, false);
    }
}

playAudio(BackgroundMusic, -1);

//playAudio(-1, HurtSFX);