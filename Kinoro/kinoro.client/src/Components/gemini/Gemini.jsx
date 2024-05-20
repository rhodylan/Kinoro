import React, { useState } from 'react'

import {Container, Row, Col, Form, Button, InputGroup, Alert, Card} from 'react-bootstrap'
import {FaPaperPlane, FaMagic, FaTrash} from 'react-icons/fa'

const Gemini = () => {
  const [value, setValue] = useState("")
  const [error, setError] = useState("")
  const [chatHistory, setChatHistory] = useState([])

  const surpriseOptions = [
    "What is the capital of Kenya?",
    "What is the population of Kenya?",
    "Who won the 2019 FIFA World Cup?"
  ]

  const surprise = () => {
    const random = Math.floor(Math.random() * surpriseOptions.length)
    setValue(surpriseOptions[random])
  }

  const getResponse = async () => {
    if (!value) {
        setError("Error! Please ask a question.");
        return;
    }

    try {
      // Convert chatHistory to an array of strings
      const history = chatHistory.map(
        (chatItem) => `${chatItem.role}: ${chatItem.parts}`
      );
      const options = {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({ history, message: value }),
      };
      const response = await fetch(
        "https://localhost:7027/api/GeminiAI",
        options
      );
      
      const data = await response.text();

      setChatHistory((oldChatHistory) => [
        ...oldChatHistory,
        {
          role: "user",
          parts: value,
        },
        {
          role: "model",
          parts: data,
        },
      ]);
      setValue("");
    } catch (error) {
        console.log(error);
        setError("Error! Something went wrong.");
    }
}

  const clear = () => {
    setValue("")
    setError("")
    setChatHistory([])
  }

  return (
    <Container className="mt-5">
      <h2>Kinoro beta chatbot</h2>
      <p>This chatbot integrated with Gemini AI Api</p>

      <Row className="mb-3">
        <Col>
          <Button
            variant="secondary"
            onClick={surprise}
            disabled={!chatHistory}
          >
            <FaMagic /> Surprise me
          </Button>
          <Button variant="danger" onClick={clear} className='mx-3'>
            <FaTrash /> Clear Chat
          </Button>
        </Col>
      </Row>
      <Row>
        <Col>
          <Form>
            <Form.Group>
              <InputGroup>
                <Form.Control
                  type="text"
                  value={value}
                  placeholder="Ask me anything"
                  onChange={(e) => setValue(e.target.value)}
                />
                <Button variant="primary" onClick={getResponse}>
                  <FaPaperPlane />
                </Button>
              </InputGroup>
            </Form.Group>
          </Form>
        </Col>
      </Row>
      {error && (
        <Row>
          <Col>
            <Alert variant="danger" onClose={() => setError("")} dismissible>
              {error}
            </Alert>
          </Col>
        </Row>
      )}
      <Row className='mt-4'>
        <Col>
          <div className="chat-history">
            {chatHistory.map((chatItem, index) => (
              <Card key={index} className={`chat-item ${chatItem.role} mb-3`}>
                <Card.Body>
                  <Card.Text>
                    <strong>{chatItem.role}:</strong> {chatItem.parts}
                  </Card.Text>
                </Card.Body>
              </Card>
            ))}
          </div>
        </Col>
      </Row>

    </Container>
  );
}

export default Gemini