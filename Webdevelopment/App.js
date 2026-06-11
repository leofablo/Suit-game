import styled from 'styled-components';

function FrequentAskQuestion({question, answer,})
{
    return (
        <details className="faq">
            <summary>{question}</summary>
            <div className="answer">{answer}</div>
        </details>
    );
}

const App = () => (
    <FrequentAskQuestion>
        question="what does "CSS" stand for?"
    </FrequentAskQuestion>
);

export default App;