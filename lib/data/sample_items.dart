import 'package:flutter/material.dart';

import '../models/item.dart';

/// The fixed content for this school activity.
///
/// The list is intentionally hard-coded: there is no backend, no network
/// access, and no user-specific data to protect.
const List<Item> sampleItems = <Item>[
  Item(
    title: 'Tocino',
    description:
        'Tocino is a sweet cured pork dish. It is made by marinating thin '
        'pork slices in sugar, salt, and spices, then frying them until '
        'caramelized.',
    icon: Icons.local_dining,
    actionLabel: 'View details',
  ),
  Item(
    title: 'Sisig',
    description:
        'Sisig is a sizzling Kapampangan dish made from chopped pork, usually '
        "pig's ears and cheeks. It is seasoned with calamansi, onions, and "
        'chili and often served on a hot plate.',
    icon: Icons.outdoor_grill,
    actionLabel: 'View details',
  ),
  Item(
    title: 'Bringhe',
    description:
        'Bringhe is a Kapampangan rice dish cooked with glutinous rice, '
        'coconut milk, and turmeric. It often includes chicken or pork and is '
        'similar to paella.',
    icon: Icons.rice_bowl,
    actionLabel: 'View details',
  ),
  Item(
    title: 'Pindang Damulag',
    description:
        'Pindang damulag is a Kapampangan cured meat dish traditionally made '
        'from carabao meat. The meat is seasoned with salt and spices, then '
        'fried until tender and browned.',
    icon: Icons.kebab_dining,
    actionLabel: 'View details',
  ),
  Item(
    title: 'Buro',
    description:
        'Buro is a Kapampangan fermented rice dish. It is commonly made by '
        'mixing cooked rice with fish or shrimp and salt, then leaving it to '
        'ferment until tangy.',
    icon: Icons.soup_kitchen,
    actionLabel: 'View details',
  ),
  Item(
    title: 'Camaru',
    description:
        'Camaru, also called kamaru, is a Kapampangan dish made from mole '
        'crickets. The crickets are sautéed with garlic, onions, and tomatoes, '
        'and are often served with calamansi.',
    icon: Icons.pest_control,
    actionLabel: 'View details',
  ),
  Item(
    title: 'Morcon',
    description:
        'Morcon is a Filipino beef roll stuffed with sausage, carrots, '
        'pickles, cheese, and egg. It is simmered in tomato sauce and served '
        'in slices.',
    icon: Icons.dinner_dining,
    actionLabel: 'View details',
  ),
];
