<?php 
// Empêcher le cache pour éviter affichage après logout
header("Cache-Control: no-cache, must-revalidate");
header("Pragma: no-cache");
header("Expires: Sat, 26 Jul 1997 05:00:00 GMT");

session_start();

// --- Initialisation des messages ---
$error = '';
$message = '';

// --- Gestion expiration de session (15 min = 900s) ---
$session_timeout = 900;
if (isset($_SESSION['last_activity']) && (time() - $_SESSION['last_activity'] > $session_timeout)) {
    session_unset();
    session_destroy();
    session_start();
    $error = "Votre session a expiré. Veuillez vous reconnecter.";
}
$_SESSION['last_activity'] = time();

// --- Connexion PDO ---
try {
    $pdo = new PDO('mysql:host=localhost;dbname=portail_pnc;charset=utf8', 'root', '');
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    die("Erreur de connexion : " . $e->getMessage());
}

// --- Détermination de la page de redirection ---
$redirectTo = $_GET['redirect'] ?? 'index.php';

// --- Gestion des raisons de redirection ---
if (isset($_GET['reauth']) && $_GET['reauth'] == 1) {
    if ($redirectTo === 'supprimer.php') {
        $_SESSION['auth_supprimer'] = false; // forcer réauth
    } elseif ($redirectTo === 'historique.php') {
        $_SESSION['auth_historique'] = false; // forcer réauth
    }
}

if (isset($_GET['interdit']) && $_GET['interdit'] == 1) {
    $error = "Accès interdit : vous n’avez pas le droit d’accéder à cette page.";
}

if (isset($_GET['expired']) && $_GET['expired'] == 1) {
    $error = "Votre session a expiré. Veuillez vous reconnecter.";
}

// --- Traitement du formulaire de connexion ---
if (isset($_POST['login_submit'])) {
    $email = trim($_POST['email'] ?? '');
    $password = trim($_POST['password'] ?? '');
    $role_selected = trim($_POST['role'] ?? '');

    if ($email === '' || $password === '') {
        $error = "Veuillez remplir tous les champs.";
    } else {
        $stmt = $pdo->prepare("SELECT * FROM admins WHERE email = ?");
        $stmt->execute([$email]);
        $admin = $stmt->fetch();

        if ($admin && password_verify($password, $admin['password'])) {
            // Vérification stricte du rôle
            if (strtolower($admin['role']) !== strtolower($role_selected)) {
                $error = "Vous ne pouvez pas vous connecter en tant que $role_selected avec ce compte.";
            } else {
                // Création de la session
                $_SESSION['admin_id'] = $admin['id'];
                $_SESSION['admin_email'] = $admin['email'];
                $_SESSION['admin_username'] = $admin['username'];
                $_SESSION['role'] = $admin['role'];
                $_SESSION['last_activity'] = time();

                // Marquer la réauth réussie
                if ($redirectTo === 'supprimer.php') {
                    $_SESSION['auth_supprimer'] = true;
                }
                if ($redirectTo === 'historique.php') {
                    $_SESSION['auth_historique'] = true;
                }

                // Redirection vers la page demandée ou index
                header("Location: $redirectTo");
                exit();
            }
        } else {
            $error = (isset($_GET['reauth']) && $_GET['reauth'] == 1)
                ? "Ré-authentification échouée. Veuillez saisir un compte valide."
                : "Identifiants invalides.";
        }
    }
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Portail PNC - Connexion</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style>
        body {
            background: linear-gradient(135deg, #f0f4ff, #e6ecf5);
            font-family: 'Inter', sans-serif;
        }
        .login-container {
            max-width: 420px;
            margin: 80px auto;
            padding: 30px;
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        }
        .login-container h2 {
            font-weight: 700;
            text-align: center;
            margin-bottom: 25px;
            color: #002855;
        }
        .form-control {
            border-radius: 10px;
            padding: 12px;
        }
        .btn-primary {
            border-radius: 10px;
            background: #002855;
            border: none;
            padding: 12px;
            font-weight: 600;
        }
        .btn-primary:hover {
            background: #004080;
        }
        .extra-links {
            margin-top: 25px;
            text-align: center;
        }
        .extra-links a {
            text-decoration: none;
            color: #fff;
            font-weight: 600;
        }
        .extra-links a:hover {
            text-decoration: none;
            opacity: 0.85;
        }

        /* Cartes verticales améliorées */
        .role-section {
            text-align: center;
            margin-bottom: 20px;
            font-weight: 600;
            color: #002855;
            font-size: 1.2rem;
        }
        .role-cards {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-bottom: 25px;
        }
        .role-card {
            cursor: pointer;
            padding: 18px;
            border: 2px solid #e0e6f0;
            border-radius: 12px;
            text-align: center;
            font-weight: 600;
            font-size: 1rem;
            color: #333;
            background: #f9fafc;
            transition: all 0.25s ease-in-out;
            box-shadow: 0 3px 6px rgba(0,0,0,0.05);
        }
        .role-card:hover {
            background: #e6f0ff;
            border-color: #004080;
            transform: translateY(-4px);
            color: #004080;
            box-shadow: 0 5px 12px rgba(0,0,0,0.1);
        }
        .btn-danger {
            border-radius: 10px;
            padding: 10px 20px;
            font-weight: 600;
            background-color: #a00;
            color: #fff;
            display: inline-block;
        }
        .btn-danger:hover {
            background-color: #d00;
        }
    </style>
     <script>
        function selectRole(role) {
            document.getElementById('selectedRole').value = role;
            document.getElementById('roleChoice').style.display = 'none';
            document.getElementById('loginForm').style.display = 'block';
        }
    </script>
</head>
<body>
    <div class="login-container">
        <h2>Connexion</h2>

        <?php if (!empty($error)): ?>
            <div class="alert alert-danger"><?= htmlspecialchars($error) ?></div>
        <?php elseif (!empty($message)): ?>
            <div class="alert alert-success"><?= htmlspecialchars($message) ?></div>
        <?php endif; ?>

        <!-- Étape 1 : choix du rôle -->
        <div id="roleChoice">
            <div class="role-section">Vous voulez vous connecter en tant que :</div>
            <div class="role-cards">
                <div class="role-card" onclick="selectRole('admin')"> Administrateur</div>
                <div class="role-card" onclick="selectRole('gestionnaire')"> Gestionnaire</div>
                <div class="role-card" onclick="selectRole('utilisateur')"> Utilisateur</div>
            </div>
        </div>

        <!-- Étape 2 : formulaire affiché après choix -->
        <form method="post" action="" id="loginForm" style="display:none;">
            <input type="hidden" name="role" id="selectedRole" value="">
            
            <div class="mb-3">
                <label class="form-label">Adresse Email</label>
                <input type="email" name="email" class="form-control" placeholder="exemple@mail.com" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Mot de passe</label>
                <input type="password" name="password" class="form-control" placeholder="********" required>
            </div>
            <button type="submit" name="login_submit" class="btn btn-primary w-100">Se connecter</button>
        </form>

        <!-- Bouton Déconnexion -->
        <?php if (isset($_SESSION['admin_id'])): ?>
            <div class="extra-links">
                <a href="logout.php" class="btn btn-danger w-100"> Déc---onnexion</a>
            </div>
        <?php endif; ?>
    </div>
</body>
</html>
