// Apply force to the position
scrollY += dragData;

// Friction: slow down the movement over time (0.9 is a good default)
dragData *= 0.9; 

// Smoothly bounce back if we go past the top
if (scrollY > scrollTop) {
    scrollY = lerp(scrollY, scrollTop, 0.1);
} 
// Smoothly bounce back if we go past the bottom
else if (scrollY < -scrollBottom) {
    scrollY = lerp(scrollY, -scrollBottom, 0.1);
}