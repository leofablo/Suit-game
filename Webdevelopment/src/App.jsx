import './App.css'

function FrequentAskQuestion({ question, answer }) {
  return (
    <details className="faq">
      <summary>{question}</summary>
      <div className="answer">{answer}</div>
    </details>
  );
}

const App = () => (
  <FrequentAskQuestion 
    question="What does CSS stand for?" 
    answer="Cascading Style Sheets"
  />
);

export default App;
