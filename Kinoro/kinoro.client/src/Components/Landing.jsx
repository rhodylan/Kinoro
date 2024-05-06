import React from 'react'
import { Navbar } from '../Components'

import { Container, Card} from 'react-bootstrap'

const Landing = () => {
    return (
      <Container className="mt-5">
        <h2>Welcome to Kinoro!</h2>
        <p className="mt-5">Version 1.0</p>

        <Card>
          <Card.Body>
            <Card.Title>What is Kinoro?</Card.Title>
            <Card.Text>
              Kinoro is a platform that allows you to join forces with people
              accross the globe to sustain the Earth through tree planting
              service.
            </Card.Text>
          </Card.Body>
        </Card>
        
        <div className='my-4'>
            <h5>What could be leading to this idea?</h5>
            <p>There are various tree planting service accross the world. But one thing in common, they are mostly individuals. Kinoro promotes centralized platform for every single organization to show their support of planting trees.</p>
        </div>
      </Container>
    );
}

export default Landing