import 'package:equatable/equatable.dart';

class Cast extends Equatable {
  final String name;
  final String character;
  
  const Cast({
    required this.name,
    required this.character,
  });
  
  factory Cast.fromActorString(String actorString) {
    final parts = actorString.split(' as ');
    if (parts.length == 2) {
      return Cast(name: parts[0].trim(), character: parts[1].trim());
    }
    return Cast(name: actorString.trim(), character: 'Unknown Role');
  }
  
  static List<Cast> parseActorsList(String actorsString) {
    if (actorsString == 'N/A' || actorsString.isEmpty) {
      return [];
    }
    final actors = actorsString.split(', ');
    return actors.map((actor) => Cast.fromActorString(actor)).toList();
  }
  
  @override
  List<Object?> get props => [name, character];
}