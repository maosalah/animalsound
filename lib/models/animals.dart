class Animal{
  final String id; 
  final String name; 
  final String image; 
  final String sound; 
  final String soundName; 
  final String imagePuzzle; 

  Animal({this.id,this.name, this.image, this.sound, this.soundName, this.imagePuzzle});

  factory Animal.fromJson(Map<String,dynamic> json) {
    return Animal(
      id: json['id'], 
      name: json['name'], 
      image: json['image'], 
      sound: json['sound'],
      soundName: json['sound_name'],
      imagePuzzle: json['image_puzzle']

    );
  }
}

