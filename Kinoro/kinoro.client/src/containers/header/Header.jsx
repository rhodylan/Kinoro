/* eslint-disable react/no-unescaped-entities */
// import React from 'react'
import people from '../../assets/people.png';
import ai from '../../assets/ai.png';
import './header.css';

const Header = () => {
  return (
    <div className='gpt3__header section__padding' id='home'>
      <div className="gpt3__header-content">
        <h1 className="gradient__text">
          Let's build something amazing with GPT-3
        </h1>
        <p>Description on the project.</p>
        <div className="gpt3__header-content__input">
          <input type="email" placeholder='Your Email'/>
          <button type="button">Get Started</button>
        </div>
        
        <div className="gpt3__header-content__people">
          <img src={people} alt="people" />
          <p>How many people visit the site.</p>
        </div> 
      </div> 
      <div className="gpt3__header-image">
          <img src={ai} alt="ai" />
      </div>
    </div>
  )
}

export default Header