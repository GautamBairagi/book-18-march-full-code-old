// import React, { useEffect, useState } from "react";
// import { FaWhatsappSquare } from "react-icons/fa";
// import { BiLogoGmail } from "react-icons/bi";
// import { Link } from "react-router-dom";
// import { FaAngleLeft } from "react-icons/fa6";

// const UserProfile = () => {
//   const [userdata, setUserdata] = useState(null);

//   useEffect(() => {
//     const storedUserData = localStorage.getItem("userdata");
//     if (storedUserData) {
//       setUserdata(JSON.parse(storedUserData));
//     }
//   }, []);

//   const firstName = userdata?.firstname || "N/A";
//   const email = userdata?.email || "N/A";
//   const promoCode = userdata?.promocode || "N/A";
//   const planName = userdata?.plan_name || "N/A";

//   const whatsappShareUrl = `https://api.whatsapp.com/send?text=My%20Promo%20Code%3A%20${promoCode}`;
//   const gmailShareUrl = `https://mail.google.com/mail/u/0/#inbox`;

//   return (
//     <div className="container mt-5 d-flex justify-content-center">
//       <div
//         className="card p-4 shadow-lg text-light bg-dark"
//         style={{ width: "400px", borderRadius: "10px" }}
//       >
//         <Link
//           to="/backdashboard"
//           className="d-flex align-items-center mb-4 text-decoration-none text-white"
//         >
//           <FaAngleLeft /> Back to Dashboard
//         </Link>

//         <h2 className="text-center fs-5" style={{ color: "goldenrod" }}>
//           User Profile
//         </h2>

//         {userdata ? (
//           <>
//             <div className="mt-3">
//               <p>
//                 <strong>Name : </strong> {firstName}
//               </p>
//               <p>
//                 <strong>Email : </strong> {email}
//               </p>
//               <p>
//                 <strong>Promo Code : </strong> {promoCode}
//               </p>
//               <p>
//                 <strong>Plan Name : </strong> {planName}
//               </p>

//               {/* Share Icons */}
//               <div className="d-flex align-items-center mt-3">
//                 <a
//                   href={whatsappShareUrl}
//                   target="_blank"
//                   rel="noopener noreferrer"
//                   className="d-flex align-items-center gap-2"
//                 >
//                   <FaWhatsappSquare className="fs-3 text-success" /> WhatsApp
//                 </a>
//                 <a
//                   href={gmailShareUrl}
//                   target="_blank"
//                   rel="noopener noreferrer"
//                   className="ms-4 d-flex align-items-center gap-2"
//                 >
//                   <BiLogoGmail className="fs-3 text-danger" /> Gmail
//                 </a>
//               </div>
//             </div>
//           </>
//         ) : (
//           <p className="text-center text-danger">No user data found</p>
//         )}
//       </div>
//     </div>
//   );
// };

// export default UserProfile;



import React, { useEffect, useState } from "react";
import { FaWhatsappSquare } from "react-icons/fa";
import { BiLogoGmail } from "react-icons/bi";
import { Link } from "react-router-dom";
import { FaAngleLeft } from "react-icons/fa6";
import axios from "axios";
import BASE_URL from "../Config";

const UserProfile = () => {
  const [userdata, setUserdata] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    // Get user ID from localStorage or another source
    const userId = localStorage.getItem("id"); // Default to 271 if not found
    
    const fetchUserData = async () => {
      try {
        setLoading(true);
        const response = await axios.get(`${BASE_URL}/users/${userId}`);
        
        if (response.data && response.data.data) {
          setUserdata(response.data.data);
        } else {
          setError("Invalid response format");
        }
      } catch (err) {
        console.error("Error fetching user data:", err);
        setError("Failed to fetch user data");
      } finally {
        setLoading(false);
      }
    };

    fetchUserData();
  }, []);

  const firstName = userdata?.firstname || "N/A";
  const email = userdata?.email || "N/A";
  const promoCode = userdata?.promocode || "N/A";
  const planName = userdata?.plan_name || "N/A";
  const timestamp = userdata?.timestamp || "N/A";

  // Format membership start date to show only date (no time)
  const formattedStartDate =
    timestamp && timestamp !== "N/A" && !isNaN(new Date(timestamp))
      ? new Date(timestamp).toLocaleDateString()
      : timestamp;

  const whatsappShareUrl = `https://api.whatsapp.com/send?text=My%20Promo%20Code%3A%20${promoCode}`;
  const gmailShareUrl = `https://mail.google.com/mail/u/0/#inbox`;

  if (loading) {
    return (
      <div className="container mt-5 d-flex justify-content-center">
        <div className="card p-4 shadow-lg text-light bg-dark" style={{ width: "400px", borderRadius: "10px" }}>
          <div className="text-center">
            <div className="spinner-border text-primary" role="status">
              <span className="visually-hidden">Loading...</span>
            </div>
          </div>
        </div>
      </div>
    );
  }

  if (error) {
    return (
      <div className="container mt-5 d-flex justify-content-center">
        <div className="card p-4 shadow-lg text-light bg-danger" style={{ width: "400px", borderRadius: "10px" }}>
          <p className="text-center">{error}</p>
        </div>
      </div>
    );
  }

  return (
    <div className="container mt-5 d-flex justify-content-center">
      <div
        className="card p-4 shadow-lg text-light bg-dark"
        style={{ width: "400px", borderRadius: "10px" }}
      >
        <Link
          to="/backdashboard"
          className="d-flex align-items-center mb-4 text-decoration-none text-white"
        >
          <FaAngleLeft /> Back to Dashboard
        </Link>

        <h2 className="text-center fs-5" style={{ color: "goldenrod" }}>
          User Profile
        </h2>

        {userdata ? (
          <>
            <div className="mt-3">
              <p>
                <strong>Name : </strong> {firstName}
              </p>
              <p>
                <strong>Email : </strong> {email}
              </p>
              <p>
                <strong>Promo Code : </strong> {promoCode}
              </p>
              <p>
                <strong>Plan Name : </strong> {planName}
              </p>
               <p>
                <strong>MemberShip Start Date : </strong> {formattedStartDate}
              </p>

              {/* Share Icons */}
              <div className="d-flex align-items-center mt-3">
                <a
                  href={whatsappShareUrl}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="d-flex align-items-center gap-2"
                >
                  <FaWhatsappSquare className="fs-3 text-success" /> WhatsApp
                </a>
                <a
                  href={gmailShareUrl}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="ms-4 d-flex align-items-center gap-2"
                >
                  <BiLogoGmail className="fs-3 text-danger" /> Gmail
                </a>
              </div>
            </div>
          </>
        ) : (
          <p className="text-center text-danger">No user data found</p>
        )}
      </div>
    </div>
  );
};

export default UserProfile;