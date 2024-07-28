import React, { useEffect, useState } from 'react'
import { Navigate } from 'react-router-dom'

import { Container, Button} from 'react-bootstrap'
import { BsClipboard } from 'react-icons/bs'

const generateReferralCode = () => {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    let code = '';
    for(let i = 0; i < 6; i++){
        code += characters.charAt(Math.floor(Math.random() * characters.length));
    }

    return code;
}

const ReferralContent = ({orgInfo, onSaveReferralCode}) => {
    const [referralCode, setReferralCode] = useState('');
    const [copied, setCopied] = useState(false);

    const generateCode = () => {
        const code = generateReferralCode();
        setReferralCode(code);
    };

    const saveCode = () => {
        onSaveReferralCode(referralCode);
    }

    const handleCopyCode = () => {
        navigator.clipboard.writeText(referralCode);
        setCopied(true);
        setTimeout(()=>{setCopied(false)}, 3000);
    };

    return (
        <Container className="mt-5 text-center">
        {orgInfo ? (
          <>
            <h1>Generate referral code for {orgInfo.orgName}</h1>
            <p>
              Click the "Generate Code" button to generate a code for volunteers
              to join your organization.
            </p>
            <Button variant="primary" onClick={generateCode}>
              Generate Code
            </Button>
            {referralCode && (
              <>
                <div className="display-3 my-4">{referralCode}</div>
                <Button
                  variant="success"
                  onClick={saveCode}
                  className="mx-auto d-block"
                >
                  Save Code
                </Button>
                <div className="mt-3">
                  <Button
                    variant="light"
                    onClick={handleCopyCode}
                    disabled={copied}
                  >
                    <BsClipboard /> {copied ? 'Copied!' : 'Copy Code'}
                  </Button>
                </div>
              </>
            )}
          </>
        ) : (
          <p>Loading...</p>
        )}
      </Container>
    );
}

const Referral = ({ isAuthenticated, user }) => {
  const [generatedCode, setGeneratedCode] = useState("");
  const [orgInfo, setOrgInfo] = useState(null);
  var userData = JSON.parse(user);
  var userId = userData?.userId;
  var userRole = userData?.role;

  const onSaveReferralCode = async (code) => {
    // e.preventDefault();

    try {
      const response = await fetch(
        `https://localhost:8080/api/Organization/${orgInfo.orgId}`,
        {
          method: "PUT",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify({
            orgId: orgInfo.orgId,
            orgReferral: code,
          }),
        }
      );

      const data = await response.json();
      if (response.ok) {
        setGeneratedCode(data.code);
        alert("Referral code is saved and updated");
      } else {
        alert(data.message);
      }
    } catch (error) {
      console.error("Error:", error);
      alert("An error occurred. Please try again");
    }
  };

  useEffect(() => {
    //fetch organization info based on the userId
    const fetchOrgInfo = async () => {
      try {
        const response = await fetch(
          `https://localhost:8080/api/Organization/${userId}`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        const data = await response.json();
        if (response.ok) {
          //set organization info
          setOrgInfo(data);
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      }
    };

    fetchOrgInfo();
  }, [isAuthenticated, user]);

  return (
    <div>
      {isAuthenticated && userRole === "organization" ? (
        <ReferralContent
          orgInfo={orgInfo}
          onSaveReferralCode={onSaveReferralCode}
        />
      ) : null}
    </div>
  );
};

export default Referral;