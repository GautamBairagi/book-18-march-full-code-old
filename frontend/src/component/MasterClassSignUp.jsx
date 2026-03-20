// import React, { useState } from "react";
// import logo from "../assets/logo.jpg"
// import { Link, useNavigate } from "react-router-dom";
// import axios from "axios";
// import BASE_URL from "../Config";

// function MasterClassSignUp() {
//   const navigate = useNavigate()
//   const [formData, setFormData] = useState({ email: '' });
//   const handleChange = (e) => {
//     setFormData({ ...formData, [e.target.name]: e.target.value });
//   };

//   const handelSubmit = async (e) => {
//     e.preventDefault();

//     try {
//       const response = await axios.post(`${BASE_URL}/saveUserVisited`, {
//         Uemail: formData.email, // 👈 Yehi tumhara correct key hai
//       });
     
//       // Optionally clear form
//       setFormData({ email: "" });
//       navigate("/selfimprovement")
//     } catch (error) {
//       console.error("Error submitting email:", error);
//     }
//   };

//   return (
//     // bg-dark
//     <div className="container-fluid bg-black min-vh-100 d-flex justify-content-center align-items-center p-3">
//       <div
//         className="text-center p-3"
//         style={{ maxWidth: "500px", width: "100%" }}
//       >
//         {/* Logo */}
//         <img
//           src={logo}
//           alt="smart-life-academy-logo"
//           className="img-fluid mb-3"
//         />

//         {/* Heading and Description */}
//         <h1 style={{ color: "#ffd24c", fontSize: "clamp(1.5rem, 6vw, 2.5rem)" }}>
//           Smart Life Academy
//         </h1>
//         <p style={{ color: "#a1a1aa", fontSize: "clamp(0.9rem, 3vw, 1rem)" }}>
//           Transform your mind and future in just 30 days with our AI-powered personal growth system.
//            Discover how to thrive in the age of Artificial Intelligence.
// Each day, you’ll receive a 6-minute self-growth podcast and a 6-minute AI skill micro-lesson, designed to help you build habits, learn faster, and stay relevant in the future.
//         </p>

//         {/* Masterclass Information */}
//         <div className="mt-4">
//           <h6 style={{ color: "white", fontSize: "clamp(1rem, 4vw, 1.25rem)" }}>
//             Get Free Access to Our 30-Day Masterclass
//           </h6>
//           <p style={{ color: "#a1a1aa", fontSize: "clamp(0.8rem, 3vw, 1rem)" }}>
//           Join thousands of learners preparing for the AI era with Smart Life Academy.
// For the next 30 days, you’ll receive daily bite-sized lessons combining timeless wisdom from the best books and powerful AI tools that shape tomorrow’s world.
// Start your transformation today — it only takes 12 minutes a day!
//           </p>
//         </div>

//         {/* Input and Button - Responsive */}
//         {/* <Link to={"/selfimprovement"}> */}
//         <form onSubmit={handelSubmit}>
//           <div className="d-flex flex-column gap-2 align-items-center">
//             <input
//               type="text"
//               name="email"
//               onChange={handleChange}
//               required
//               placeholder="Enter your email to begin your 30-Day Smart Upgrade Journey"
//               className="form-control custom-input"
//               style={{
//                 backgroundColor: "#27272a",
//                 color: "white",
//                 border: "1px solid #a1a1aa",
//                 maxWidth: "100%",
//                 padding: "10px",
//                 borderRadius: "5px",
//                 fontSize: "clamp(0.8rem, 3vw, 1rem)",
//               }}
//             />


//             <button type="submit"
//               className="btn w-100"
//               style={{
//                 backgroundColor: "#ffd24c",
//                 color: "black",
//                 padding: "10px",
//                 borderRadius: "5px",
//                 fontSize: "clamp(0.9rem, 3vw, 1rem)",
//               }}
//             >
//               Start My Free 30-Day Masterclass
//             </button>
//           </div>
//         </form>
//         {/* </Link> */}

//         <p
//           style={{
//             color: "#a1a1aa",
//             fontSize: "clamp(0.8rem, 3vw, 1rem)",
//             marginTop: "1rem",
//           }}
//         >
//           By entering your email, you’ll get free access to our 30-day Smart Life Masterclass — a unique daily mix of book wisdom and AI micro-skills — plus occasional updates about the program.
//           You can unsubscribe anytime.
//         </p>
//       </div>
//     </div>
//   );
// }

// export default MasterClassSignUp;




import React, { useState } from "react";
import logo from "../assets/logo.jpg"
import kvkkNotice from "../assets/kvkk_notice_image-removebg-preview.png";
import { Link, useNavigate } from "react-router-dom";
import axios from "axios";
import BASE_URL from "../Config";

function MasterClassSignUp() {
  const navigate = useNavigate()
  const [formData, setFormData] = useState({ email: '' });
  const [currentLang, setCurrentLang] = useState('en'); // Default to English (Google Translate will handle other languages)
  
  const handleChange = (e) => {
    setFormData({ ...formData, [e.target.name]: e.target.value });
  };

  const handelSubmit = async (e) => {
    e.preventDefault();

    try {
      const response = await axios.post(`${BASE_URL}/saveUserVisited`, {
        Uemail: formData.email, // 👈 Yehi tumhara correct key hai
      });
     
      // Optionally clear form
      setFormData({ email: "" });
      navigate("/selfimprovement")
    } catch (error) {
      console.error("Error submitting email:", error);
    }
  };

  // Function to handle privacy notice click
  const handlePrivacyNoticeClick = (e) => {
    e.preventDefault();
    const privacyUrl = currentLang === 'tr' ? '/privacy' : '/privacy';
    window.open(privacyUrl, '_blank');
  };

  return (
    // bg-dark
    <div className="container-fluid bg-black min-vh-100 d-flex justify-content-center align-items-center p-3">
      <div
        className="text-center p-3"
        style={{ maxWidth: "500px", width: "100%" }}
      >
        {/* Logo */}
        <img
          src={logo}
          alt="smart-life-academy-logo"
          className="img-fluid mb-3"
        />

        {/* Language is English by default; Google Translate widget handles other languages */}

        {/* Heading and Description */}
        <h1 style={{ color: "#ffd24c", fontSize: "clamp(1.5rem, 6vw, 2.5rem)" }}>
          Smart Life Academy
        </h1>
        <p style={{ color: "#a1a1aa", fontSize: "clamp(0.9rem, 3vw, 1rem)" }}>
          {currentLang === 'tr' 
            ? "Zihin ve geleceğinizi sadece 30 günde yapay zeka destekli kişisel gelişim sistemimizle dönüştürün. Yapay Zeka Çağında nasıl gelişeceğinizi keşfedin. Her gün, alışkanlık kazanmanıza, daha hızlı öğrenmenize ve gelecekte güncel kalmanıza yardımcı olmak için tasarlanmış 6 dakikalık bir kişisel gelişim podcast'i ve 6 dakikalık bir yapay zeka becerisi mikro-dersi alacaksınız."
            : "Transform your mind and future in just 30 days with our AI-powered personal growth system. Discover how to thrive in the age of Artificial Intelligence. Each day, you'll receive a 6-minute self-growth podcast and a 6-minute AI skill micro-lesson, designed to help you build habits, learn faster, and stay relevant in the future."
          }
        </p>

        {/* Masterclass Information */}
        <div className="mt-4">
          <h6 style={{ color: "white", fontSize: "clamp(1rem, 4vw, 1.25rem)" }}>
            {currentLang === 'tr' 
              ? "30 Günlük Masterclass'a Ücretsiz Erişim Kazanın"
              : "Get Free Access to Our 30-Day Masterclass"
            }
          </h6>
          <p style={{ color: "#a1a1aa", fontSize: "clamp(0.8rem, 3vw, 1rem)" }}>
            {currentLang === 'tr' 
              ? "Smart Life Academy ile yapay zeka çağına hazırlanan binlerce öğrenciye katılın. Önümüzdeki 30 gün boyunca, en iyi kitaplardan zamansız bilgeliği ve yarının dünyasını şekillendiren güçlü yapay zeka araçlarını birleştiren günlük küçük dersler alacaksınız. Dönüşümünüze bugün başlayın - günde sadece 12 dakika sürer!"
              : "Join thousands of learners preparing for the AI era with Smart Life Academy. For the next 30 days, you'll receive daily bite-sized lessons combining timeless wisdom from the best books and powerful AI tools that shape tomorrow's world. Start your transformation today — it only takes 12 minutes a day!"
            }
          </p>
        </div>

        {/* Input and Button - Responsive */}
        <form onSubmit={handelSubmit}>
          <div className="d-flex flex-column gap-2 align-items-center">
            <input
              type="text"
              name="email"
              onChange={handleChange}
              required
              placeholder={currentLang === 'tr' 
                ? "30 Günlük Akıllı Yükseltme Yolculuğunuza Başlamak için E-postanızı Girin"
                : "Enter your email to begin your 30-Day Smart Upgrade Journey"
              }
              className="form-control custom-input"
              style={{
                backgroundColor: "#27272a",
                color: "white",
                border: "1px solid #a1a1aa",
                maxWidth: "100%",
                padding: "10px",
                borderRadius: "5px",
                fontSize: "clamp(0.8rem, 3vw, 1rem)",
              }}
            />

            {/* KVKK Notice - Added between email input and button */}
            <div className="d-flex align-items-center p-2 mt-2 mb-2" 
                 style={{ 
                   backgroundColor: "#1a1a1a", 
                   borderRadius: "5px",
                   width: "100%",
                   fontSize: "clamp(0.7rem, 2.5vw, 0.9rem)"
                 }}>
              <div className="me-2" style={{ color: "#4ade80" }}>
               <img src={kvkkNotice} alt="KVKK Icon" style={{ width: 250, height: 300, objectFit: 'contain' }} />
              </div>
              <div className="text-start" style={{ color: "#a1a1aa" }}>
                {currentLang === 'tr' 
                  ? <>E-posta adresiniz sadece 30 günlük kitap özetlerini gönderme amacıyla işlenir. Detaylı bilgi için: <a href="#" onClick={handlePrivacyNoticeClick} style={{ color: "#ffd24c", textDecoration: "underline" }}>Aydınlatma Metni</a></>
                  : <>Your email address is processed only for the purpose of sending 30-day book summaries. For detailed information: <a href="#" onClick={handlePrivacyNoticeClick} style={{ color: "#ffd24c", textDecoration: "underline" }}>Privacy Notice</a></>
                }
              </div>
            </div>

            <button type="submit"
              className="btn w-100"
              style={{
                backgroundColor: "#ffd24c",
                color: "black",
                padding: "10px",
                borderRadius: "5px",
                fontSize: "clamp(0.9rem, 3vw, 1rem)",
              }}
            >
              {currentLang === 'tr' 
                ? "Ücretsiz 30 Günlük Masterclass'ımı Başlat"
                : "Start My Free 30-Day Masterclass"
              }
            </button>
          </div>
        </form>

        <p
          style={{
            color: "#a1a1aa",
            fontSize: "clamp(0.8rem, 3vw, 1rem)",
            marginTop: "1rem",
          }}
        >
          {currentLang === 'tr' 
            ? "E-postanızı girerek, 30 günlük Smart Life Masterclass'ımıza ücretsiz erişim elde edeceksiniz - bu, kitap bilgeliği ve yapay zeka mikro-becerilerinin benzersiz bir günlük karışımıdır - artı program hakkında ara sıra güncellemeler. İstediğiniz zaman abonelikten çıkabilirsiniz."
            : "By entering your email, you'll get free access to our 30-day Smart Life Masterclass — a unique daily mix of book wisdom and AI micro-skills — plus occasional updates about the program. You can unsubscribe anytime."
          }
        </p>
      </div>
    </div>
  );
}

export default MasterClassSignUp;