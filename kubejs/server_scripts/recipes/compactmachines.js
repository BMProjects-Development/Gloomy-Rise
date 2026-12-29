onEvent('recipes', event => {
  event.shaped(
    Item.of('compactmachines:tunnel', '{definition:{id:"compactmachines:item"}}'),
    [
      'AAA',
      'EBE',
      'AAA'
    ],
    {
      A: 'compactmachines:wall',
      B: 'xreliquary:void_tear',
	  E: 'integrateddynamics:part_connector_mono_directional'
    }
  )

  event.shaped(
    Item.of('compactmachines:tunnel', '{definition:{id:"compactmachines:redstone_in"}}'),
    [
      'CBC',
      'CDC',
      'CBC'
    ],
    {
      C: 'compactmachines:wall',
	  B: 'integrateddynamics:part_connector_mono_directional',
	  D: 'create:electron_tube'
    }
  )
  
  event.remove({ output: 'compactmachines:wall' })
  event.shaped(
    Item.of('compactmachines:wall', 16),
    [
      ' R ',
      'ASA',
      ' A '
    ],
    {
      R: 'minecraft:redstone',
      S: '#forge:storage_blocks/steel',
	  A: 'botania:manasteel_ingot'
    }
  )
})

onEvent('recipes', event => {
  const tiers = [
    'compactmachines:machine_tiny',
    'compactmachines:machine_small',
    'compactmachines:machine_normal',
    'compactmachines:machine_large',
    'compactmachines:machine_giant',
    'compactmachines:machine_maximum'
  ]

  tiers.forEach(machine => event.remove({ output: machine }))

  event.shaped('compactmachines:machine_tiny', [
    'WWW',
    'WCW',
    'WWW'
  ], {
    W: 'compactmachines:wall',
    C: 'minecraft:chest'
  })

  for (let i = 1; i < tiers.length; i++) {
    event.shaped(tiers[i], [
      'WWW',
      'WPW',
      'WWW'
    ], {
      W: 'compactmachines:wall',
      P: tiers[i - 1]
    })
  }
})