import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const JokenPokemonApp());
}

class JokenPokemonApp extends StatelessWidget {
  const JokenPokemonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(useMaterial3: true),
      debugShowCheckedModeBanner: false,
      home: const BattleView(),
    );
  }
}

// 1. MODELO DE DADOS
class Pokemon {
  final String name;
  final String imagePath;
  Pokemon({required this.name, required this.imagePath});
}

final List<Pokemon> starters = [
  Pokemon(name: "Charmander", imagePath: "images/charmander.png"),
  Pokemon(name: "Bulbasaur", imagePath: "images/bulbassaur.png"),
  Pokemon(name: "Squirtle", imagePath: "images/squirtle.png"),
];

// 2. TELA PRINCIPAL
class BattleView extends StatefulWidget {
  const BattleView({super.key});
  @override
  State<BattleView> createState() => _BattleViewState();
}

class _BattleViewState extends State<BattleView> {
  Pokemon? playerPokemon;
  Pokemon? computerPokemon;
  String? resultMessage;

  void play(Pokemon selected) {
    final random = Random();
    setState(() {
      playerPokemon = selected;
      computerPokemon = starters[random.nextInt(3)];
      if (playerPokemon!.name == computerPokemon!.name) {
        resultMessage = "Empatou!";
      } else if (
        (playerPokemon!.name == "Charmander" && computerPokemon!.name == "Bulbasaur") ||
        (playerPokemon!.name == "Bulbasaur" && computerPokemon!.name == "Squirtle") ||
        (playerPokemon!.name == "Squirtle" && computerPokemon!.name == "Charmander")
      ) {
        resultMessage = "Venceu";
      } else {
        resultMessage = "Perdeu";
      }
    });
  }

  void reset() {
    setState(() {
      playerPokemon = null;
      computerPokemon = null;
      resultMessage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7E9D0),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 22),
            const Center(child: PokemonLogo()),
            const SizedBox(height: 180),
            if (playerPokemon == null && computerPokemon == null)
              Center(child: BattleEmptyState(onTap: reset))
            else ...[
              Center(
                child: BattleArena(
                  player: playerPokemon!,
                  computer: computerPokemon!,
                ),
              ),
              const SizedBox(height: 8),
              Center(child: BattleResult(result: resultMessage!)),
            ],
            const Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Center(child: PokemonFooter()),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: starters.map((poke) => Expanded(
                  child: PokemonOption(
                    pokemon: poke,
                    selected: playerPokemon?.name == poke.name,
                    onTap: () => play(poke),
                  ),
                )).toList(),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

// 3. WIDGETS REUTILIZÁVEIS
class PokemonLogo extends StatelessWidget {
  const PokemonLogo({super.key});
  @override
  Widget build(BuildContext context) {
    return Image.asset("images/logo_pokemon.png", height: 140);
  }
}

class BattleEmptyState extends StatelessWidget {
  final VoidCallback? onTap;
  const BattleEmptyState({super.key, this.onTap});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Image.asset("images/gotcha.png", height: 80),
        ),
        const SizedBox(height: 12),
        const Text(
          "Escolha seu Pokémon para iniciar a batalha!",
          style: TextStyle(fontSize: 16),
        ),
      ],
    );
  }
}

class BattleArena extends StatelessWidget {
  final Pokemon player;
  final Pokemon computer;
  const BattleArena({super.key, required this.player, required this.computer});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          PokemonCard(pokemon: player, label: "Jogador"),
          PokemonCard(pokemon: computer, label: "Computador"),
        ],
      ),
    );
  }
}

class PokemonCard extends StatelessWidget {
  final Pokemon pokemon;
  final String label;
  const PokemonCard({super.key, required this.pokemon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(pokemon.imagePath, width: 120, height: 120),
        const SizedBox(height: 4),
        Text(pokemon.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}

class BattleResult extends StatelessWidget {
  final String result;
  const BattleResult({super.key, required this.result});
  @override
  Widget build(BuildContext context) {
    return Text(
      result,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red),
    );
  }
}

class PokemonFooter extends StatelessWidget {
  const PokemonFooter({super.key});
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(bottom: 8.0),
      child: Text("Faça sua jogada de mestre", style: TextStyle(fontSize: 16)),
    );
  }
}

class PokemonOption extends StatelessWidget {
  final Pokemon pokemon;
  final bool selected;
  final VoidCallback onTap;
  const PokemonOption({super.key, required this.pokemon, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Image.asset(
            selected ? "images/pokeball_selected.png" : "images/pokeball_unselected.png",
            width: 45,
          ),
          Text(pokemon.name, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}