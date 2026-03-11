<?php
// Define navigation menu for header
$navigation = [
    ['id' => 1, 'name' => 'Coffee'],
    ['id' => 2, 'name' => 'Drinks'],
    ['id' => 3, 'name' => 'Pastries'],
    ['id' => 4, 'name' => 'Meals']
];

$section = 0; // Current active menu

// Include header
include '../includes/header.php';
?>

<h1>Welcome to Creative Cafe</h1>
<p>Enjoy our delicious coffee and fresh pastries!</p>

<?php
// Include footer
include '../includes/footer.php';
?>


<?php
require '../cms/includes/database-connection.php';             // Create PDO object
require '../cms/includes/functions.php';                       // Functions 
$sql       = "SELECT id, forename, surname, joined, picture FROM member;"; // SQL
$statement = $pdo->query($sql);                                // Run query
$members   = $statement->fetchAll();                           // Get data
?>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8">
    <title>Formatting data in HTML pages</title>
    <link rel="stylesheet" type="text/css" href="css/styles.css" />
  </head>
  <body>
    <div class="member-summary-grid">
      <?php foreach ($members as $member) { ?>
        <div class="member-summary">
          <!-- Filename for blank image has been updated (different to print book) -->
          <img src="../cms/uploads/<?= html_escape($member['picture'] ?? 'blank-member.png') ?>"
               alt="<?= html_escape($member['forename']) ?>" class="profile">
          <h2><?= html_escape($member['forename']) ?> <?= html_escape($member['surname']) ?></h2>
          <p>Member since:<br><?= format_date($member['joined']) ?></p>
        </div>
      <?php } ?>
    </div>
  </body>
</html>