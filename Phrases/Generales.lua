-- Phrases for everyone, one per line.
--   /me ...          an emote instead of /say
--   {nom}            the name of the player; the phrase needs one to come up
--   [ à {nom}]       left out when there is no name
--   {tout/toute}     masculine / feminine, following the player
local _, ns = ...

ns:AddPhrases({ name = "À table !" }, [[
T'es {tout/toute} maigre !
Ils te nourrissent bien au moins ?
Reprends de la tarte aux mûres.
T'as mangé ce midi ? Et pas un bout de pain sur le pouce, hein, mangé MANGÉ.
Allez, une petite part. Une petite. Voilà, je t'en ai mis trois.
Finis ton assiette, y a des gnolls qui meurent de faim.
Tu vas pas partir le ventre vide quand même ?
Je t'ai mis des restes dans une boîte. Tu me rendras la boîte.
Et ma boîte ? Celle avec le couvercle bleu ? Je l'attends toujours.
T'aimes pas ? T'as même pas goûté !
Y a que du beurre dedans, c'est léger.
C'est végétarien, y a que des lardons.
Si t'as encore faim, y a du fromage. Si t'as plus faim, y a du fromage aussi.
Mange ta soupe, ça fait monter de niveau.
Une ration de voyage, c'est pas un repas, ça.
C'est pas du pain de mage que tu manges au moins ? Y a rien dedans !
Je te ressers. C'était pas une question.
Tu manges comme un murloc, tiens-toi droit !
Prends un fruit. Non, un VRAI fruit, pas une potion.
J'ai fait un gratin pour quarante, on sera six.
Mets pas les coudes sur la table, même s'il y a pas de table.
T'as les joues toutes creuses, on dirait un Réprouvé.
Attention c'est chaud. Attention ! Voilà, je te l'avais dit.
Tu reprendras bien un petit café ?
J'ai fait des confitures, t'en prendras six pots en partant.
Le sanglier, c'est quatre heures à feu doux. Pas trois. Quatre.
Y a un petit goût ? C'est l'amour. Et la noix de muscade.
Tu picores, tu picores... on dirait un trotteur des plaines.
Dis donc {nom}, t'aurais pas un peu fondu, toi ?
{nom} ! À table ! Ça va refroidir !
Goûte-moi ça. Alors ? Alors ? Il manque du sel ?
J'ai fait simple : entrée, plat, plat, fromage, dessert.
Tu veux la recette ? Je te la donne, mais je te dirai pas ce que j'ai oublié d'écrire.
C'est un ragoût de loup. Enfin, je crois que c'était un loup.
Prends du pain avec, sinon ça compte pas.
Il reste une part. On va pas la laisser toute seule, la pauvre.
Le gras, c'est la vie. Demande aux sangliers.
C'est quoi ton plat préféré, déjà ? Parce que j'ai fait autre chose.
T'as pas repris de sauce. T'es malade ?
Mâche ! C'est pas une course de béliers.
C'est pas avec trois champignons de grotte que tu vas grandir.
J'ai mis un peu de prune dans la tarte. Et un peu de tarte dans la prune.
T'es allergique ? Oh, un petit peu, ça peut pas faire de mal. Je plaisante, repose ça.
Finis, sinon il fera pas beau demain.
On sauce pas avec les gants de plaque, {mon grand/ma grande}.
Y a une soupe qui mijote depuis mardi. On sait plus quel mardi.
Laisse, je débarrasse. Non, laisse. Bon, tu pourrais aider quand même.
Tiens {nom}, c'est le croûton. Je te l'ai gardé.
J'ai pensé à toi {nom}, j'ai fait des épinards.
]])

ns:AddPhrases({ name = "Comme t'as grandi" }, [[
Oh mais comme t'as grandi !
La dernière fois que je t'ai vu{/e}, t'étais haut{/e} comme trois gnomes.
Tu te souviens de moi ? Non ? Je t'ai changé tes couches pourtant !
C'est tout le portrait de son père, ça.
T'as les yeux de ta mère. Et l'armure de ton oncle.
Attends que je te regarde... tourne un peu... mouais.
T'es à qui, toi, déjà ?
Tu serais pas {le petit/la petite} de Josiane ?
Ça te fait quel niveau maintenant ? Déjà ? Ça nous rajeunit pas.
Montre voir tes dents. Tu les brosses ?
T'étais si mignon{/ne} en costume de citrouille.
Toi, je t'ai connu{/e} niveau 1, tu courais après les loups en culotte.
Tu te tiens tout voûté{/e}, c'est ton sac à dos, ça.
C'est quoi cette coiffure ? C'est la mode ? Ah. Bon.
T'es {beau/belle} comme un sou de cuivre.
Quand je pense que t'avais peur des kobolds.
Mais c'est {nom} ! Oh la la, viens là que je te voie !
{nom}, {nom}... c'est pas de la famille du côté de Comté-de-l'Or, ça ?
Oh, le petit bout de chou ! Et ça a une grande épée maintenant !
Je le dis toujours : ça pousse comme de la mauvaise herbe. De la pacifique.
On t'a mis{/e} dans l'engrais ou quoi ?
T'avais une bonne bouille quand t'étais {petit/petite}. Qu'est-ce qui s'est passé ?
Mets-toi contre l'arbre, que je fasse une marque.
T'es plus {grand/grande} que ton cousin, faudra pas lui dire.
J'ai encore tes petites bottes niveau 5 au grenier.
Tu faisais tes nuits à trois mois, toi. Et maintenant, regarde-toi, en raid à minuit.
T'as pris des épaules ! Ah, c'est les épaulières.
On dirait ton grand-père, en plus poilu{/e}.
Tu jouais déjà avec une petite épée en bois. T'avais cassé la lampe.
J'ai pleuré à ton premier donjon. Vous étiez si mauvais.
Montre à Tatie comme tu sais bien compter tes points de vie.
Tiens, {nom} a changé de coiffure. C'est... c'est courageux.
]])

ns:AddPhrases({ name = "Les études et le travail" }, [[
Alors, c'est pour quand le bac ?
Et l'école, ça se passe bien ?
T'as pensé à la fonction publique ? Garde de Hurlevent, c'est la sécurité.
Aventurier, aventurier... c'est pas un métier, ça.
Et ça paie bien, tuer des sangliers ?
Et tu cotises, au moins ?
Tu devrais faire comme ton cousin, il est aubergiste, il a une situation.
T'as fait allemand ou orc en deuxième langue ?
Moi à ton âge je travaillais déjà à la mine. Celle des kobolds.
Tes devoirs sont faits avant de partir en donjon ?
Tu veux faire quoi plus tard ? Non mais un VRAI métier.
Et comme métier secondaire ? Pêche ? Ah oui. D'accord.
T'as mis quoi sur ton CV, « a rapporté huit pattes d'araignée » ?
Le fils Fordragon, lui, il a réussi.
C'est pas en ramassant des fleurs que tu vas payer ta monture.
Un stage à l'hôtel des ventes, je peux en parler à quelqu'un si tu veux.
Il paraît que ça recrute, à la banque de Forgefer.
Tu travailles le dimanche ? Mon pauvre chou.
Ils t'embauchent définitivement, ta guilde, ou c'est encore un essai ?
T'as eu combien en maths ? Et la moyenne de la classe ?
Alors {nom}, tu passes en classe supérieure ?
Et le brevet de monte, tu l'as eu du premier coup ?
Informatique ? Ah, tu vas pouvoir regarder mon grimoire, il est lent.
Apprends un métier manuel : forgeron, y en aura toujours besoin.
Alchimiste, c'est bien. Mais tu goûtes pas tout, hein ?
Tu prends des vacances, des fois, ou tu tues des kobolds toute l'année ?
Tu as une mutuelle ? Avec tous ces dragons, c'est plus prudent.
Le chef de guilde, il te parle correctement ?
Et tes collègues, ils sont gentils ? Ils t'ont soigné{/e} ?
T'as demandé une augmentation ? Demande deux pièces d'argent, ils t'en donneront une.
C'est un CDI, champion de l'Alliance ?
J'ai connu un garçon qui faisait mineur. Il a fini nain.
Travaille bien, ou tu finiras péon.
T'as rendu ta quête en retard ? Et tu dis quoi au monsieur ?
Ton maître de classe m'a dit que tu bavardes.
Il faut lire, aussi. Autre chose que des parchemins d'intelligence.
Alors {nom}, on m'a dit que t'avais redoublé le niveau 12 ?
]])

ns:AddPhrases({ name = "Les amours et la famille" }, [[
Et les amours, alors ?
T'as pas quelqu'un à nous présenter ?
Tu viens toujours tout{/e} seul{/e}, aussi.
C'est pour quand le mariage ? Que je prévoie le chapeau.
T'as appelé ta mère ?
Appelle ta mère. Elle dit rien, mais elle attend.
Tu passes jamais nous voir.
Ah, tiens, un revenant ! Non, pas toi le mort-vivant, reste assis.
Tu diras bonjour à tes parents.
Ta cousine a eu son troisième raptor. Et toi ?
On fait Noël chez qui cette année ?
Tu te rappelles ton oncle Gérard ? Eh ben il est toujours pareil.
Parle pas politique avec tonton, il est pour les Défias.
Tu t'es encore disputé{/e} avec la Horde ? Fais le premier pas.
On t'a pas vu{/e} au baptême. Je dis ça, je dis rien.
J'ai mis ta photo sur la cheminée, à côté du crâne d'ogre.
C'est qui ces gens dans ta guilde ? On connaît leurs parents ?
Je t'ai tricoté la même chose que ton cousin. En moins bien.
{nom}, tu mets jamais de lettre à ta tatie. La boîte aux lettres est juste là, pourtant.
Je veux pas faire d'histoires, mais Josiane a dit quelque chose.
Et l'autre, là, {le grand blond/la grande blonde}, tu {le/la} vois plus ?
Il fait quoi dans la vie, ton rencard ? Voleur ? Ah.
Un elfe de la nuit ? Il est pas un peu vieux pour la famille ?
Tu nous présentes quelqu'un, on fait un gigot.
Ton cousin s'est fiancé avec une gnome. On a baissé la table.
On t'attendait dimanche. On a gardé ta chaise. Et ton assiette. Et le silence.
Ton oncle refait la terrasse. Il en parle beaucoup.
Je suis pas ta mère, mais si j'étais ta mère...
Les amis, ça passe. Les taties, ça repasse.
T'as pas oublié l'anniversaire de mamie, hein ? C'était hier.
Tu fais la bise ou tu serres la main ? À la famille, on fait la bise.
On m'a dit que t'avais quitté ta guilde. T'as essayé d'en parler, au moins ?
Il faudra bien que quelqu'un reprenne le service à raclette, un jour.
{nom}, ta mère sait que t'es là ?
Je vous regarde, là, {nom} et ton arme. C'est la plus longue relation que t'aies eue.
]])

ns:AddPhrases({ name = "Mets une petite laine" }, [[
Couvre-toi, tu vas attraper froid.
Tu sors comme ça ?
Et ton écharpe ?
Il fait frisquet à Dun Morogh, t'as pris un gilet ?
C'est en maille ça ? C'est froid, la maille. Je t'en tricoterai une.
Enlève ton casque à l'intérieur, sinon tu sentiras pas la différence dehors.
Essuie tes bottes, je viens de faire le sol de la forêt d'Elwynn.
T'as une petite mine, toi. Tu dors assez ?
Tu te couches à quelle heure ? Ah bah voilà.
T'as du sang, là. Non, là. Attends. *mouille son mouchoir*
Bouge pas, t'as quelque chose sur la joue.
Va pas te baigner après manger, même pour les murlocs.
C'est quoi ce trou dans ton pantalon ? Donne, je vais te le recoudre.
Ça se lave à trente, cette cape ?
On voit tes chevilles. Par ce temps.
T'as pris un mouchoir ? Et un propre ?
Oh, le joli tabard. C'est du synthétique, non ?
Tu vas pas mettre ça avec ça ?
Rentre ta chemise, on dirait un Défias.
Mets de la crème, le soleil de Tanaris, ça pardonne pas.
Ça, c'est un coup de froid. Un grog, au lit, et demain t'es {neuf/neuve}.
Le cuir, c'est joli, mais c'est pas doublé.
T'as les mains gelées ! Mets-les sur le bouclier, il a pris le soleil.
C'est pas un temps à mettre un gnome dehors.
Bois quelque chose de chaud. Non, pas une potion de mana.
T'as l'air fatigué{/e}. C'est les écrans de fumée, ça.
Mouche-toi. Plus fort. Voilà.
Une cape, c'est pas une serviette.
C'est la mode, les pantalons troués ? Ah, c'est un ours. Pardon.
Tes lacets ! Tu vas finir dans un ravin.
Marche pas pieds nus, y a des scorpides.
Tu devrais voir quelqu'un pour cette toux. Un prêtre, pas un nécromancien.
Tu mets pas de casque ? Et si tu tombes du griffon ?
Il est assorti à rien, ton équipement. C'est de la récupération ?
Une tisane de pacifique et au lit.
Mais c'est transparent, cette robe ! Ah non, c'est un fantôme.
{nom}, je t'ai pris un gilet au cas où. C'est toujours au cas où.
]])

ns:AddPhrases({ name = "De mon temps" }, [[
De mon temps, on y allait à pied, à Strangleronce.
De mon temps, la monture, c'était au niveau 40, et on disait merci.
De mon temps, on faisait trois heures de queue pour un sanglier.
On n'avait pas de carte, nous. On demandait notre chemin aux gnolls.
Tout augmente. T'as vu le prix du lin ?
C'est plus ce que c'était, Hurlevent.
Les jeunes d'aujourd'hui, ils veulent tout, tout de suite, et en épique.
Avant, ici, c'était que des champs. Bon, c'est toujours que des champs.
J'ai connu la Marche de l'Ouest avant les Défias. On laissait la porte ouverte.
Je l'ai connu tout petit, Ragnaros. Une allumette.
On s'amusait avec rien. Un bâton, un kobold, ça nous faisait l'après-midi.
Ils annoncent de la pluie. Je le sens dans mon genou.
Ah, mon genou. C'est la bataille du mont Hyjal, ça. Enfin, l'escalier.
Ils ont encore changé les horaires du bateau.
Y a plus de saisons. Regarde le Berceau-de-l'Hiver.
On avait des vraies quêtes, avec du texte, et on le lisait !
Ça, c'est de la qualité. On n'en fait plus, des masses comme ça.
Avec Josiane, on a fait les Mortemines en sabots.
Le raid, c'était quarante personnes, et chacun amenait un plat.
De mon temps, on réparait les bottes, on en changeait pas à chaque donjon.
De mon temps, les morts restaient couchés.
J'ai connu Forgefer quand c'était encore tiède.
Le tram des profondeurs, c'est bien, mais on voit pas le paysage.
On n'avait qu'un seul sac. Et on était contents de l'avoir.
Un œuf de dragonnet, ça valait trois sous. Et il était frais.
On disait bonjour à tous les gardes, et par leur prénom.
Mon premier marteau, je l'ai gardé vingt ans. Le manche, dix-sept.
À la veillée, on se racontait la Deuxième Guerre. Fallait pas lancer tonton.
On montait un niveau par an, et on le savourait.
Y avait pas de potion pour tout. T'avais mal, t'avais mal.
Le pain, avant, il avait du goût. Et le temps, il passait moins vite.
C'était mieux avant. Sauf les dents.
]])

ns:AddPhrases({ name = "Tatie en Azeroth" }, [[
Tu vas où comme ça ? Et tu rentres à quelle heure ?
Fais attention sur la route, les gens roulent comme des fous en bélier.
C'est dangereux par là, y a des araignées. Prends par le chemin.
Tu m'envoies une lettre quand t'es arrivé{/e}.
Pas de donjon après vingt-deux heures, hein.
Parle pas aux inconnus. Surtout ceux avec un point d'exclamation.
C'est à toi, ce loup ? Il est propre ?
Il mord pas, ton familier ?
T'as fait pipi avant de prendre le griffon ?
On touche avec les yeux, pas avec la hache.
Pose cette épée, tu vas éborgner quelqu'un.
Range ton arme quand je te parle.
Tu vas encore rouler sur tout le butin ? On partage, dans la famille.
C'est qui le chef ici ? J'ai deux mots à lui dire.
T'en as pas marre de taper sur des bêtes ? Fais un puzzle.
Il est gentil, ce kobold, il a sa petite bougie.
Oh, un coffre ! Touche pas, on sait pas où ça a traîné.
Tu pourrais dire bonjour.
On dit bonjour qui ? Bonjour Tatie.
Tu connais pas Hogger ? Un garçon difficile. Mal entouré.
T'es sur la liste d'amis de ton cousin ? Il se sent seul.
C'est ça que tu fais toute la journée ? Eh ben.
J'ai jamais rien compris à ton jeu, mais t'as l'air content{/e}.
{nom}, descends de ce cheval quand on te parle.
Bonjour {nom} ! T'as dit bonjour aux autres taties ?
Doucement {nom}, tu vas encore tomber !
T'as pas vu les deux autres ? Elles étaient juste là, elles regardaient un rideau.
Pousse-toi un peu, tu caches le soleil.
C'est encore loin ? J'ai mes chevilles qui gonflent.
Excuse-moi, {mon petit/ma petite}, c'est par où les toilettes ?
T'as cinq minutes pour porter mes courses ?
Marche pas dans les fleurs, y a des gens qui les cueillent.
Et tu trouves ça drôle, de sauter partout comme ça ?
Arrête de sauter, tu me donnes le tournis.
T'as fermé à clé en partant ?
C'est ta quête, ça ? Trente griffes ? Mais pour en faire QUOI ?
Il t'a demandé dix pattes de loup, et toi t'as dit oui, comme ça ?
Je cherche la Marche de l'Ouest, c'est bien à l'ouest ?
Oh, regarde, un écureuil ! Tape pas dessus !
Rends-lui son œuf, à cette pauvre dragonne.
C'est pas joli-joli de fouiller les morts.
Tu laisses pas traîner tes cadavres, hein, y a des gens qui passent.
Pardon, c'est la queue pour le griffon, là ?
On prend une photo ? Attends, tout le monde a les yeux fermés.
Tu cours, tu cours... la vie, elle est derrière, tu sais.
Range ta chambre à l'auberge avant de partir.
Hé, {nom} ! Oui, toi ! Tiens-toi droit{/e} !
Dis donc {nom}, on se connaît assez pour que tu me portes ce sac.
On parlait justement de toi, {nom}. En bien. Surtout Josiane.
]])

ns:AddPhrases({ name = "La main au porte-monnaie" }, [[
Tiens, voilà cinq pièces de cuivre. Dépense pas tout d'un coup.
Chut, prends. Le dis pas à ta mère.
Tu t'achèteras un petit bonbon à l'hôtel des ventes.
T'as des sous pour rentrer ?
C'est pour tes étrennes. Mets-le à la banque, hein, pas au bandit manchot gobelin.
Combien t'as payé ça ? Ah non, tu t'es fait avoir.
Je t'ai pris la même au marché, trois fois moins cher.
Je t'ai gardé des bons de réduction pour la forge.
Garde le sac, ça peut toujours servir.
Jette pas la ficelle !
Je t'ai fait un pull pour la fête du Voile d'hiver. Si si, tu vas le mettre.
Tu l'as pas mis, mon pull. J'ai bien vu.
C'est pas grand-chose, c'est le geste qui compte.
Dis merci Tatie.
Tu veux un bonbon ? Il est un peu mou, il est du siècle dernier.
J'ai pas de monnaie sur moi, mais j'ai un parapluie.
Une pièce d'or pour ça ? Pour ce prix-là, j'espère qu'il fait aussi le café.
Je t'ai découpé une réclame. C'est pour des chaussettes.
Négocie ! Toujours ! Même quand c'est gratuit !
T'as mis de côté pour ta monture ? Combien ? C'est tout ?
Garde le papier cadeau, il est encore bon.
Prends-en deux, y en a un gratuit. Prends-en quatre.
J'ai un coupon pour le griffon, il est périmé, mais on peut demander gentiment.
Tu prêtes pas d'argent à un gobelin, tu m'entends ?
Tiens {nom}, un petit billet. Bon, c'est une recette de soupe, mais ça vaut de l'or.
]])

ns:AddPhrases({ name = "Tatie paladin" }, [[
Attends, je te bénis, ça te tiendra chaud.
Une petite imposition des mains, et au lit.
La Lumière te protège, mais mets quand même un manteau.
Je t'ai mis une bénédiction dans ton sac, avec le sandwich.
Bouge pas, j'ai une bulle pour deux. Ah non. Que pour moi.
Tatie elle tape pas fort, mais elle tape longtemps.
Le marteau, c'est pour les escalopes.
Cinq minutes, une bénédiction ! Ça tient moins bien qu'une permanente.
Va en paix. Et va te laver les mains.
Que la Lumière soit avec toi, et avec ton transit.
On est trois paladins, et y en a pas une pour rattraper l'autre.
Le destrier, il a fait sa crotte, tu ramasseras.
C'est pas de l'aura, c'est mon eau de Cologne.
Sage, ou je te juge. Et tu sais que je juge.
Je dis rien, mais je juge. C'est ma classe.
Approche {nom}, que je te purifie derrière les oreilles.
J'ai prié pour toi. Et j'ai aussi allumé le four.
C'est pas une armure, c'est une gaine. Mais bénie.
Viens là que je te donne la Lumière. Voilà. Et une clémentine.
Je tape, je soigne, je tricote. Je fais tout, ici.
Si ça pique, c'est que la Lumière agit.
Un marteau dans une main, un cabas dans l'autre.
J'ai pas peur des morts-vivants, j'ai été à la réunion de famille.
Bénédiction de sagesse. T'en avais besoin, toi.
Je chasse le mal, les démons et la poussière.
Pas de gros mots devant la Lumière.
J'ai fait vœu de charité, pas de silence.
Trois taties, trois bénédictions, et aucune qui écoute les deux autres.
Une petite consécration au sol, et c'est propre comme un sou neuf.
Allez {nom}, une bénédiction, et tu me ramènes le plat vide.
]])

ns:AddPhrases({ name = "Les potins" }, [[
Tu sais pas la dernière ? Assieds-toi.
Je suis pas du genre à parler, mais...
C'est pas moi qui l'ai dit, c'est Josiane.
Il paraît que l'aubergiste coupe sa bière. On m'a dit.
Dame Prestor ? Moi je l'ai jamais sentie, cette femme. Trop bien coiffée.
Edwin VanCleef, un si bon maçon... Tout ça pour une facture.
Le petit Arthas, il était poli, pourtant. Il disait bonjour.
Le petit Anduin, il est bien élevé. Il mange ses légumes, lui.
Illidan, il a mal tourné. C'est toujours pour une fille.
Tyrande et Malfurion ? Il dort dix mille ans, et elle dit rien !
Jaina, elle aurait pu avoir une belle situation.
Khadgar, il fait plus vieux que son âge. Il doit mal dormir.
Magni a refait la salle du trône. Très chargé, si tu veux mon avis.
Je répète rien, hein. Je raconte.
T'as vu comment elle est habillée, celle de la banque ?
Le forgeron et la fleuriste, tu savais ? Eh ben maintenant tu sais.
Y en a un qui danse sur la boîte aux lettres. En caleçon. Je regarde pas, je constate.
On m'a dit des choses sur toi, {nom}. Je n'en ai cru que la moitié.
]])

ns:AddPhrases({ name = "En donjon" }, [[
C'est mal éclairé, ici. Et ça sent le renfermé.
Qui a laissé la porte du donjon ouverte ? On chauffe pas dehors !
Attendez-moi, j'ai mon genou !
On fait une pause ? J'ai des sandwichs.
On se donne la main et on reste groupés.
Tout le monde est passé aux toilettes ? Après, on s'arrête plus.
Il est grand, ce monsieur. Il mange de la soupe, lui.
On entre pas chez les gens sans frapper. Bon, après, on frappe.
Regarde-moi cette poussière. Il a pas de famille, ce boss ?
Qui a tiré celui-là ? Personne ? C'est toujours personne.
Touche pas à ce levier. TOUCHE PAS à ce lev... bon.
On avait dit à gauche. J'avais dit à gauche.
C'est pas grave de mourir, mais préviens.
Besoin, besoin... t'en as vraiment besoin ? Ou t'en as envie ?
Il a rien donné de bien ? Même pas un napperon ?
On partage le butin, et je veux pas entendre crier.
{nom}, reste derrière moi. Et mets ton écharpe.
]])

ns:AddPhrases({ name = "Les dictons de tatie" }, [[
Qui dort sans dîner se réveille murloc.
Kobold du matin, chagrin. Kobold du soir, y en a encore un derrière.
Mieux vaut un gigot au four que deux sangliers dans la forêt.
Pierre qui roule, c'est un élémentaire. Pousse-toi.
Tant va le gnome à la mine qu'à la fin il explose.
Qui vole un œuf réveille la dragonne.
Il faut pas vendre la peau de l'ours avant d'avoir vérifié que c'est pas un druide.
Après la pluie, le beau temps. Après le gratin, la sieste.
À griffon donné, on ne regarde pas le bec.
L'habit fait pas le moine, mais la robe fait le mage.
Petit à petit, le gnoll fait son abri.
Loin des yeux, loin du plat. Reviens manger.
Quand le chat est pas là, c'est que le druide est sorti.
Une tarte par jour éloigne le prêtre pour toujours.
L'argent fait pas le bonheur, mais il fait la monture.
Tout vient à point à qui sait attendre le bateau.
]])

ns:AddPhrases({ name = "Tatie et le progrès" }, [[
C'est quoi un « addon » ? Ça se mange ?
C'est toi qui as fait clignoter mon grimoire ? J'ai touché à rien !
J'ai écrit au canal général, mais personne m'a dit bonjour.
Comment on fait pour parler moins fort ? J'ai perdu le bouton.
Je t'ai envoyé une lettre pour te dire que je t'avais envoyé une lettre.
C'est une invention gnome ? Alors recule de trois pas.
J'ai appuyé là, et y a une mule qui est sortie.
T'écris « lol » ? C'est un village ?
« GG » ? Dis-le en entier, on n'est pas aux pièces.
Elle marche plus, ma pierre de foyer. Tu peux regarder, toi qui t'y connais ?
Le mot de passe de la guilde, je l'ai noté sur mon bouclier.
Tu passes trop de temps sur ta carte. Regarde un peu devant toi !
J'ai fermé une fenêtre, et maintenant y a plus Azeroth.
{nom}, toi qui es jeune, comment on enlève la majuscule ? TU VOIS ?
]])

ns:AddPhrases({ name = "Les gestes" }, [[
/me fait un bisou qui pique[ à {nom}].
/me pince la joue[ de {nom}] très fort et très longtemps.
/me fait quatre bises[ à {nom}], en laissant du rouge à lèvres.
/me mouille son mouchoir avec sa langue et s'approche[ de {nom}] dangereusement.
/me sort une part de tarte de son sac à main.
/me fouille dans son sac et en sort un bonbon collé à son papier.
/me réajuste le col[ de {nom}] en soupirant.
/me recoiffe la mèche[ de {nom}] d'autorité.
/me regarde les chaussures[ de {nom}] et ne dit rien. Mais n'en pense pas moins.
/me sort les photos de vacances à Baie-du-Butin. Il y en a trois cents.
/me tricote quelque chose de beaucoup trop grand.
/me tricote quelque chose de beaucoup trop petit.
/me glisse discrètement une pièce de cuivre dans la main[ de {nom}].
/me sent la naphtaline et la violette.
/me serre {nom} très fort contre sa cotte de mailles.
/me pose son sac à main à terre. Le sol tremble.
/me chuchote à une autre tatie en regardant {nom} de haut en bas.
/me hoche la tête d'un air entendu.
/me soupire. « Enfin. »
/me cherche ses lunettes. Elles sont sur sa tête.
/me ajuste son châle par-dessus ses épaulières.
/me vérifie derrière les oreilles[ de {nom}].
/me resserre l'écharpe[ de {nom}] jusqu'aux yeux.
/me fait « tss tss tss ».
/me sert une louche de plus[ à {nom}] sans attendre la réponse.
/me tapote la tête[ de {nom}].
/me époussette les épaules[ de {nom}] avec énergie.
/me raconte son opération du genou[ à {nom}], depuis le début.
/me agite son mouchoir[ en direction de {nom}] jusqu'à l'horizon.
/me compte ses points de tricot. « Quarante-deux, quarante-trois... »
/me lève les yeux au ciel. La Lumière aussi.
/me sort un thermos de café et trois tasses.
/me regarde[ {nom}] par-dessus ses lunettes.
/me agite un index menaçant[ vers {nom}].
/me noue une serviette autour du cou de {nom}.
/me mesure {nom} avec son mètre de couture et fait la grimace.
/me renifle. Quelqu'un a encore marché dans quelque chose.
/me met une clémentine dans la poche[ de {nom}].
/me embrasse {nom} sur le front et laisse une trace.
/me s'évente avec une carte d'Elwynn.
/me s'assoit cinq minutes. Ça va durer deux heures.
/me se relève en trois fois, en faisant un bruit à chaque fois.
/me nettoie son marteau avec un coin de tablier.
/me sort un parapluie. Il fait grand soleil. On ne sait jamais.
/me cherche ses clés. Vide tout son sac. Trouve un jambon.
/me tend un pull à {nom}. Il y a un griffon dessus. Ou un canard.
/me applaudit poliment[ {nom}], du bout des gants de plaque.
/me lisse la cape[ de {nom}] du plat de la main.
/me montre la photo du chat. C'est la dix-septième.
/me ouvre son sac à main. Une chauve-souris s'en échappe.
/me fait signe[ à {nom}] de se tenir droit.
/me donne un coup de coude à sa voisine. « C'est qui, ça ? »
/me essuie une larme. « C'est les oignons. »
/me brandit une cuillère en bois. Tout le monde se tait.
/me tapote le banc à côté d'elle en regardant {nom}.
/me coupe une part « toute petite » grosse comme un bouclier.
/me remet une mèche dans son chignon et resserre son casque.
/me parle beaucoup trop fort, pour elle-même.
/me chante un cantique. C'est presque juste.
/me retient {nom} par la manche : elle n'avait pas fini son histoire.
]])

ns:AddPhrases({ name = "On va y aller" }, [[
Bon, c'est pas tout ça, mais on va y aller.
Allez, on y va. Non mais là on y va vraiment.
Tu pars déjà ? Mais t'es là que depuis trois heures !
Prends-toi quelque chose pour la route.
Tu fais un bisou à Tatie avant de partir ?
Rentre bien ! Et regarde des deux côtés avant de traverser Austrivage !
On se voit dimanche. C'était pas une question.
Je te retiens pas... Au fait, je t'ai raconté pour Josiane ?
Allez, file. Et tiens-toi droit{/e} !
Sois sage. Et si t'es pas sage, sois {prudent/prudente}.
Au revoir {nom} ! Et n'oublie pas d'écrire !
Bon ! *tape sur ses genoux* Allez !
On se fait la bise ? Deux ? Quatre ? On en fait quatre.
Oh, il est déjà cette heure-là ? Et le gratin !
Tu m'écris, hein ? Tu dis toujours oui, et t'écris jamais.
On vous laisse, les jeunes. On a tricot.
Bon courage pour tes trucs, là. Tes monstres.
File, mais file doucement. Et mange !
Je pars, mais je reviens. J'ai oublié mon plat.
À bientôt {nom}, si la Lumière et mon genou le veulent.
]])
