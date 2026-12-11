# Cluada

## Constats suite à l'audit

- D'après la **requête 3** le chiffre d'affaires de la machine à café est de 904,60 €.
- D' après **la requête 4** La boisson la plus populaire est l'espresso.
- Les employées ont dépensé entre 20 et 30€ en café en général sauf **Marc Petit** qui a dépensé 143,10€, soit une consommation moyenne de plus de 9 cafés par jour ! (**requêtes 5 et 6**).
- Cette personne tire ses cafés à toutes les heures entre 8h et 16h sauf sur le temps de midi (12h et 13h).(**requête 7**)

## Constats sur les éléments qui semblent étranges

- Après 21h, on remarque 3 badgeages d'entrée par la porte arrière. (**requête 8**)
- La **requête 9** nous permet de voir que ces entrées après 21h par la porte de derrière ont été faites avec le badge de **Nadia Benali** dont l'id est 15.
- La **requête 10** permet de voir que cette personne est censée être en congé lors de ces 3 jours de présence. En effet, elle est présente les 16, 17, 18 juin 2026 alors que ses congés sont du 15 au 26 juin 2026.
- La **requête 11** permet de voir que le badge a servi a la machine à café une fois chacun de ces soirs là.
- Les **requêtes 12 et 13** permettent de voir que le badge du parking utilisé ces soirs-là est différent du badge qui a ouvert la porte arrière. Ce badge appartient à **Julien WEBER** qui était présent ces jours en questions en journée sur ses horaires de bureau, mais qui est revenu sur le parking les soirs et a ouvert les portes avec le badge d'une employée en congés.

**Conclusion :** Une entrée tardive dans l'entreprise avec le badge de quelqu'un d'autre peut poser des questions ...

## Phase 3 - justification des cardinalités

### Cardinalité 1,n

Un visiteur est reçu par un ou plusieurs employés (car il peut venir plusieurs fois)

### Cardinalité 0,n

Un employé reçoit de 0 à n visiteurs (Certains employés peuvent ne pas recevoir de visiteurs et d'autres pourront recevoir plusieurs visites.)

Comme les deux cardinalités sont en n, la règle R3 s'applique et il va falloir créer deux relations : une 'visiteur' et une 'visite' tirée de l'association.
