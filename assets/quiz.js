/* AI-generated code (unreviewed by a human) */
(function () {
  var questions = document.querySelectorAll('.quiz .q');
  Array.prototype.forEach.call(questions, function (question) {
    var buttons = question.querySelectorAll('button[data-ok]');
    var feedback = question.querySelector('.feedback');
    Array.prototype.forEach.call(buttons, function (button) {
      button.addEventListener('click', function () {
        Array.prototype.forEach.call(buttons, function (b) {
          b.classList.remove('correct', 'wrong');
        });
        var correct = button.getAttribute('data-ok') === 'true';
        button.classList.add(correct ? 'correct' : 'wrong');
        if (feedback) {
          feedback.textContent = correct
            ? question.getAttribute('data-correct')
            : question.getAttribute('data-wrong');
        }
      });
    });
  });
})();
