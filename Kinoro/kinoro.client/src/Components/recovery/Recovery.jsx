import React, {useState} from 'react'
import { useNavigate } from 'react-router-dom'
import { Navbar } from '../../Components'

const Recovery = () => {
  const [email, setEmail] = useState("");
  const usenavigate = useNavigate();

  const recovery = async (e) => {
    e.preventDefault();

    try{
        const response = await fetch("https://localhost:7027/api/Auth/recovery", {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify({ email }),
        });

        const data = await response.json();

        if (response.ok) {
          alert("Recovery email sent successfully");
        } else {
          alert(data.message);
        }

    }catch(error){
        console.error("Error:", error);
        alert("An error occurred. Please try again");
    }
  };

  return (
    <div className="recovery-container">
      <section className="py-3 py-md-5 py-xl-8">
        <div className="container">
          <div className="row">
            <div className="col-12">
              <div className="mb-5">
                <h2 className="display-5 fw-bold text-center">
                  Recover Your Account
                </h2>
                <p className="text-center m-0">
                  Enter your email address below to recover your account.
                </p>
              </div>
            </div>
          </div>
        </div>
        <div className="row justify-content-center">
          <div className="col-12 col-lg-10 col-xl-8">
            <div className="row gy-5 justify-content-center">
              <div className="col-12 col-lg-5">
                <form onSubmit={recovery}>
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
                      <div className="d-grid">
                        <button
                          className="btn btn-lg btn-dark rounded-0 fs-6"
                          type="submit"
                        >
                          Reset Password
                        </button>
                      </div>
                    </div>
                  </div>
                </form>
              </div>
            </div>
          </div>
        </div>
      </section>
    </div>
  );
}

export default Recovery