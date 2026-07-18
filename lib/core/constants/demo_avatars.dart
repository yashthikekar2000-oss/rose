/// Stable randomuser.me portrait URLs used for avatars on the static screens.
class DemoAvatars {
  DemoAvatars._();

  static String woman(int n) => 'https://randomuser.me/api/portraits/women/$n.jpg';
  static String man(int n) => 'https://randomuser.me/api/portraits/men/$n.jpg';

  // Named people used across chat / messages / notifications.
  static final aanya = woman(65);
  static final jordan = man(32);
  static final marcus = man(45);
  static final elena = woman(28);
  static final rohan = man(51);

  static final sarah = woman(12);
  static final ariya = woman(41);
  static final liam = man(22);
  static final chloe = woman(76);
  static final dev = man(68);

  static final arjun = man(19);
  static final kabir = man(83);
}
