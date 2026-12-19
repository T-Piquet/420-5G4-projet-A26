+++
title = "Atelier"
weight = 50
+++

## Objectif de l'atelier

L'objectif est d'apprendre à construire et préparer un NAS personnel pour le partage de fichiers et l'implémentation d'applications.

## Scénario

Nous allons utiliser TrueNAS. Il faut une clé USB de 16 Go, un laptop ou un PC, ainsi qu'un stockage externe.

### Installation de TrueNAS et création du dataset

1. Télécharger [TrueNAS Community Edition](https://www.truenas.com/download/).

2. Télécharger [Rufus](https://rufus.ie/en/).

3. Démarrer Rufus et brancher une clé USB de 16 Go minimum.

4. Choisir l'ISO de TrueNAS et la clé USB dans Rufus.

5. Démarrer la création de la clé d'installation de TrueNAS avec Rufus.

6. Une fois la création terminée, éjecter la clé USB.

7. Brancher le laptop avec un câble Ethernet au routeur.

8. Brancher la clé USB dans le laptop. Dans les étapes suivantes, « laptop » désigne aussi un PC.

9. Faire démarrer le laptop sur la clé USB, soit en modifiant l'ordre de démarrage dans le BIOS, soit en appuyant sur la touche de sélection du volume de démarrage (par exemple, F9).

10. Suivre les instructions d'installation et choisir les paramètres par défaut.

11. Depuis un autre ordinateur, ouvrir un navigateur Web et accéder à TrueNAS avec l'adresse IP du laptop.

12. Créer un compte et un mot de passe, puis les noter.

13. Connecter le stockage externe au laptop et redémarrer TrueNAS avec l'option reboot. Entrer « redémarrage » comme raison.

14. Une fois TrueNAS redémarré, se reconnecter depuis l'autre appareil et ouvrir l'onglet **Storage**.

15. Appuyer sur **Create Pool**, donner un nom au pool et choisir une disposition dans **Data** (consulter les notes de cours pour choisir celui qui vous convient mieux sinon choisir le RAID). Sélectionner le stockage dans **VDEVS**. Les autres champs devraient se remplir automatiquement; sinon, les compléter avec les informations du stockage.

16. Appuyer sur **Create Pool**.

17. Ouvrir l'onglet **Datasets**, puis appuyer sur **Add Dataset**.

18. Donner un nom au dataset, choisir **SMB** comme type de partage, puis appuyer sur **Save**.

### Créer et utiliser le partage SMB avec Windows

19. Ouvrir les paramètre de TrueNas et créez un utilisateur local pour accéder aux fichiers. Choisissez un nom et un mot de passe, évitez d'utiliser le compte administrateur.

20. Dans **Shares → Windows Shares (SMB)**, ajoutez un partage pour le dataset créé à l'étape 18. Donnez-lui un nom et accordez l'accès à l'utilisateur créé à l'étape précédente. Enregistrez et activez le service SMB si TrueNAS le demande.

21. Déconnectez vous du trueNas et reconnectez vous avec le nouvel utilisateur créé pour le tester.

### Ajouter Tailscale pour l'accès à distance

22. Si vous n'avez pas déjà de compte, créez-en un sur [tailscale.com](https://tailscale.com).

23. Dans TrueNAS, ouvrez **Apps**, recherchez les applications disponibles, puis installez **Tailscale**.

24. Dans la console d'administration Tailscale, créez une clé d'authentification. Dans TrueNAS, ouvrez les paramètres de l'application Tailscale et entrez cette clé, donnez un nom d'hôte au NAS, cochez **Userspace**, puis enregistrez. Ne partagez pas la clé d'authentification.

25. Sur votre ordinateur, installez Tailscale depuis [tailscale.com/download](https://tailscale.com/download), puis connectez-vous au même compte Tailscale.

26. Dans la console d'administration Tailscale, vérifiez que le NAS et l'autre ordinateur apparaissent comme connectés. Copiez l'adresse Tailscale du NAS.

27. Depuis l'autre ordinateur, ouvrez un navigateur et entrez l'adresse du NAS. Utilisez le même protocole et le même port que pour accéder à l'interface TrueNAS sur le réseau local, par exemple :
   ```text
   https://<IP_TAILSCALE_DU_TRUENAS>
   ```

### Se connecter au storage depuis votre ordinateur windows

28. Ouvrez l'explorateur de fichier et faîtes un clic droit sur **emplacements réseaux**, choisissez **Connectez un lecteur réseau..** cliquez sur **Se connectr à un site web permettant ... **

29. entrez l'addresse ip de tailscale pour votre truenas ainsi que le chemin de votre shared SMB de l'étape 20 ex: `100.95.53.35\test\storage`. Appuyez sur suivant.

30. Entrez les informations du compte local que vous avez créé précédemment et voilà vous avez accès!

31. Testez de transférer un fichier dans le storage pour vous assurez que vous avec les permissions.

32. Si vous n'avez pas les permission allez dans les option du share SMB et ajoutez toutes les permissions au compte local et recommencez.


Si vous avez des problèmes référez vous au docs de TrueNas ou contactez nous
