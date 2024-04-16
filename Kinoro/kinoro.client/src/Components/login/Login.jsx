import React , {useEffect, useState} from 'react'
import { useNavigate } from 'react-router-dom'
import Google from '../../assets/google.png'
import { FaEyeSlash, FaEye } from 'react-icons/fa'
import Cookies from 'js-cookie';

const Login = ({setIsAuthenticated}) => {
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [showpassword, setShowpassword] = useState(false);
  const [rememberMe, setRememberMe] = useState(false);
  const usenavigate = useNavigate();

  const submitLogin = async (e) => {
    e.preventDefault();

    if (validateAuth()) {
      try {
        const response = await fetch("https://localhost:7027/api/Auth/login", {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify({ email, password }),
        });

        const data = await response.json();

        if (response.ok) {
          //check cookie
          if (rememberMe) {
            Cookies.set("rememberedEmail", email, { expires: 7 });
          } else {
            Cookies.remove("rememberedEmail");
          }
          //store userId in localStorage
          localStorage.setItem("user", JSON.stringify(data.response));
          setIsAuthenticated(true);
          authSuccess();
        } else {
          authFail(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      }
    }
  }

  const rememberedEmail = Cookies.get('rememberedEmail');
  useEffect(() => {
    if (rememberedEmail) {
      setEmail(rememberedEmail);
      setRememberMe(true);
    }
  }, [rememberedEmail]);

  const handleRememberChange = (e) => {
    setRememberMe(e.target.checked);
  };

  const handleTogglePassword = () => {
    setShowpassword(!showpassword);
  }
  
  const validateAuth = () => {
    let result = true;
    if (email === '' || email === null) {
        result = false;
        alert('Please Enter Username');
    }
    if (password === '' || password === null) {
        result = false;
        alert('Please Enter Password');
    }
    return result;
  }

  const authSuccess = () => {
    usenavigate("/dashboard");
  }

  const authFail = (message) => {
    alert(message);
  }

  return (
    <div className="login-container">
      <section className="py-3 py-md-5 py-xl-8">
        <div className="container">
          <div className="row">
            <div className="col-12">
              <div className="mb-5">
                <h2 className="display-5 fw-bold text-center">Sign In</h2>
                <p className="text-center m-0">
                  Don't have an account? <a href="/register">Sign up</a>
                </p>
              </div>
            </div>
          </div>
          <div className="row justify-content-center">
            <div className="col-12 col-lg-10 col-xl-8">
              <div className="row gy-5 justify-content-center">
                <div className="col-12 col-lg-5">
                  <form onSubmit={submitLogin}>
                    <div className="row gy-3 overflow-hidden">
                      <div className="col-12">
                        <div className="form-floating mb-3">
                          <input
                            type="email"
                            value={email}
                            onChange={(e) => setEmail(e.target.value)}
                            className="form-control border-0 border-bottom rounded-0"
                            name="email"
                            id="email"
                            placeholder="Email"
                            required
                          />
                          <label htmlFor="email" className="form-label">
                            Email
                          </label>
                        </div>
                      </div>
                      <div className="col-12">
                        <div className="form-floating mb-3 position-relative">
                          <input
                            type={showpassword ? "text" : "password"}
                            value={password}
                            onChange={(e) => setPassword(e.target.value)}
                            className="form-control border-0 border-bottom rounded-0 pr-5"
                            name="password"
                            id="password"
                            placeholder="Password"
                            required
                          />
                          <label htmlFor="password" className="form-label">
                            Password
                          </label>
                          <span
                            className="position-absolute top-50 end-0 translate-middle-y me-2"
                            style={{ cursor: "pointer" }}
                            onClick={handleTogglePassword}
                          >
                            {showpassword ? <FaEyeSlash /> : <FaEye />}
                          </span>
                        </div>
                      </div>
                      <div className="col-12">
                        <div className="row justify-content-between">
                          <div className="col-6">
                            <div className="form-check">
                              <input
                                type="checkbox"
                                className="form-check-input"
                                id="remember"
                                checked={rememberMe}
                                onChange={handleRememberChange}
                              />
                              <label
                                htmlFor="remember"
                                className="form-check-label"
                              >
                                Remember me
                              </label>
                            </div>
                          </div>
                          <div className="col-6">
                            <div className="text-end">
                              <a
                                href="/recovery"
                                className="link-secondary text-decoration-none"
                              >
                                Forgot password?
                              </a>
                            </div>
                          </div>
                        </div>
                      </div>
                      <div className="col-12">
                        <div className="d-grid">
                          <button
                            className="btn btn-lg btn-dark rounded-0 fs-6"
                            type="submit"
                          >
                            Log In
                          </button>
                        </div>
                      </div>
                    </div>
                  </form>
                </div>
                <div className="col-12 col-lg-2 d-flex align-items-center justify-content-cernter gap-3 flex-lg-column">
                  <div
                    className="bg-dark h-100 d-none d-lg-block"
                    style={{ width: "1px" }}
                  ></div>
                  <div
                    className="bg-dark w-100 d-lg-none"
                    style={{ height: "1px" }}
                  ></div>
                  <div>or</div>
                  <div
                    className="bg-dark h-100 d-none d-lg-block"
                    style={{ width: "1px" }}
                  ></div>
                  <div
                    className="bg-dark w-100 d-lg-none"
                    style={{ height: "1px" }}
                  ></div>
                </div>
                <div className="col-12 col-lg-5 d-flex align-items-center">
                  <div className="d-flex gap-3 flex-column w-100 bg-dark">
                    <a
                      href="#!"
                      className="btn bsb-btn-2xl btn-outline-light rounded-0 d-flex align-items-center"
                    >
                      <img src={Google} alt="google" />
                      <span className="ms-2 fs-6 flex-grow-1">
                        Continue with Google
                      </span>
                    </a>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>
    </div>
  );
}

export default Login