import React, {useState} from 'react'
import { useNavigate } from 'react-router-dom'
import Plant from '../../assets/plant.jpg'
import { Navbar } from '../../Components'
import { FaEyeSlash, FaEye } from 'react-icons/fa'

const Register = () => {
  const [fullname, setFullname] = useState('');
  const [username, setUsername] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [showpassword, setShowpassword] = useState(false);
  const [contactnum, setContactnum] = useState('');
  const [role, setRole] = useState('user');
  const usenavigate = useNavigate();

  const register = async (e) => {
    e.preventDefault();

    try{
      const response = await fetch("https://localhost:7027/api/Auth", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({ fullname, username, email, password, role, contactnum }),
      });

      const data = await response.json();

      if (response.ok) {
        alert("Registration successful");
        usenavigate("/login");
      } else {
        alert(data.message);
      }

    } catch (error) {
      console.error("Error:", error);
      alert("An error occurred. Please try again");
    }
  }

  const handleTogglePassword = () => {
    setShowpassword(!showpassword);
  }

  return (
    <div className="register-container">
      <section className="container d-flex justify-content-center align-items-center vh-100 mb-2">
        <div className="box bg-white rounded shadow-sm w-100">
          <div className="row">
            <div className="col-md-6">
              <img
                src={Plant}
                alt="People plant tree"
                className="img-fluid rounded"
              />
            </div>
            <div className="col-md-6 py-3 px-5">
              <header className="display-5 fw-bold text-center">
                <h2>Sign Up</h2>
              </header>
              <p className="text-center mb-4">
                Already have an account? <a href="/login">Sign in</a>
              </p>
              <form onSubmit={register}>
                <div className="row">
                  <div className="col-md-6">
                    <div className="mb-3">
                      <label htmlFor="fullname" className="form-label">
                        Full Name
                      </label>
                      <input
                        type="text"
                        value={fullname}
                        onChange={(e) => setFullname(e.target.value)}
                        className="form-control"
                        name="fullname"
                        id="fullname"
                        placeholder="John Doe"
                        required
                      />
                      <div className="form-text">
                        Full name as per identification.
                      </div>
                    </div>
                  </div>
                  <div className="col-md-6">
                    <div className="mb-3">
                      <label htmlFor="fullname" className="form-label">
                        Username
                      </label>
                      <input
                        type="text"
                        value={username}
                        onChange={(e) => setUsername(e.target.value)}
                        className="form-control"
                        name="username"
                        id="username"
                        placeholder="johndoe23"
                        required
                      />
                      <div className="form-text">Username must be unique.</div>
                    </div>
                  </div>
                  <div className="mb-3">
                    <label htmlFor="email" className="form-label">
                      Email Address
                    </label>
                    <input
                      type="email"
                      value={email}
                      onChange={(e) => setEmail(e.target.value)}
                      className="form-control"
                      name="email"
                      id="email"
                      placeholder="johndoe@example.com"
                      required
                    />
                  </div>
                  <div className="mb-3 position-relative">
                    <label htmlFor="password" className="form-label">
                      Password
                    </label>
                    <div className="input-group">
                      <input
                        type={showpassword ? "text" : "password"}
                        value={password}
                        onChange={(e) => setPassword(e.target.value)}
                        className="form-control"
                        name="password"
                        id="password"
                        placeholder="*********"
                        required
                      />
                      <span
                        className="input-group-text bg-transparent border-0 position-absolute top-0 end-0 mt-2 me-2"
                        style={{ cursor: "pointer" }}
                        onClick={handleTogglePassword}
                      >
                        {showpassword ? <FaEyeSlash /> : <FaEye />}
                      </span>
                    </div>
                    <div className="form-text">
                      Your password must be at least 8 characters long.
                    </div>
                  </div>
                  <div className="mb-3">
                    <label htmlFor="contactnum" className="form-label">
                      Contact number
                    </label>
                    <input
                      type="number"
                      value={contactnum}
                      onChange={(e) => setContactnum(e.target.value)}
                      className="form-control"
                      name="contactnum"
                      id="contactnum"
                      placeholder="012122234"
                      required
                    />
                  </div>
                  <div className="mb-3">
                    <input
                      type="checkbox"
                      className="form-check-input"
                      id="agreeTerms"
                      required
                    />
                    <label
                      className="form-check-label px-2"
                      htmlFor="agreeTerms"
                    >
                      I agree to the{" "}
                      <a href="/terms" target="_blank">
                        terms and conditions
                      </a>
                      .
                    </label>
                  </div>
                </div>
                <div className="col-12">
                  <div className="d-grid">
                    <button
                      className="btn btn-lg btn-dark rounded fs-6"
                      type="submit"
                    >
                      Register
                    </button>
                  </div>
                </div>
              </form>
            </div>
          </div>
        </div>
      </section>
    </div>
  );
}

export default Register