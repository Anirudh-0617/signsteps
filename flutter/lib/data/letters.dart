/// ASL fingerspelling letters with plain-language handshape cues.
/// Cues are visual only — no audio dependency, by design.
class SignLetter {
  const SignLetter(this.letter, this.cue, this.tip);
  final String letter;
  final String cue;
  final String tip;
}

const List<SignLetter> kLetters = [
  SignLetter('A', 'Fist, thumb resting against the side', 'Keep fingers curled tight.'),
  SignLetter('B', 'Four fingers up together, thumb tucked across palm', 'Palm faces forward.'),
  SignLetter('C', 'Hand curved like holding a cup', 'Shape the letter C with your whole hand.'),
  SignLetter('D', 'Index up, other fingers touch thumb making a circle', 'Circle below, pointer above.'),
  SignLetter('E', 'Fingers curled down, thumb tucked under', 'Like a loose fist, fingertips down.'),
  SignLetter('F', 'Index and thumb form a circle, three fingers up', 'OK sign, palm forward.'),
  SignLetter('G', 'Index pointing sideways, thumb parallel', 'Point to your left.'),
  SignLetter('H', 'Index and middle pointing sideways together', 'Two fingers, sideways.'),
  SignLetter('I', 'Pinky up, fist closed', 'Only the smallest finger rises.'),
  SignLetter('J', 'Pinky up, draw a J in the air', 'I plus a hook motion.'),
  SignLetter('K', 'Index and middle up in a V, thumb between them', 'Thumb touches middle finger base.'),
  SignLetter('L', 'Thumb and index form an L', 'Right angle, palm forward.'),
  SignLetter('M', 'Thumb tucked under three fingers', 'Three fingers fold over thumb.'),
  SignLetter('N', 'Thumb tucked under two fingers', 'Like M with two fingers.'),
  SignLetter('O', 'All fingers curve to meet thumb, making an O', 'Round and closed.'),
  SignLetter('P', 'Like K but pointing down', 'V with thumb, aimed down.'),
  SignLetter('Q', 'Like G but pointing down', 'Index and thumb point down.'),
  SignLetter('R', 'Index and middle crossed', 'Cross your fingers, palm forward.'),
  SignLetter('S', 'Fist, thumb across the front of fingers', 'Thumb over, not beside (that is A).'),
  SignLetter('T', 'Fist, thumb poking up between index and middle', 'Thumb tip shows through.'),
  SignLetter('U', 'Index and middle up together', 'Two fingers, touching.'),
  SignLetter('V', 'Index and middle up in a V', 'Peace sign.'),
  SignLetter('W', 'Index, middle and ring up, spread', 'Three fingers up.'),
  SignLetter('X', 'Index bent like a hook', 'One hooked finger.'),
  SignLetter('Y', 'Thumb and pinky out, middle fingers folded', 'Shaka shape.'),
  SignLetter('Z', 'Index draws a Z in the air', 'Trace it: across, diagonal, across.'),
];
