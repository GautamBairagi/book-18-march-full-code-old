import axios from "axios";
import React, { useState, useEffect } from "react";
import { Link, useNavigate } from "react-router-dom";
import { toast, ToastContainer } from "react-toastify";
import "react-toastify/dist/ReactToastify.css";
import BASE_URL from "../Config";
import SignupContent from "./SignupContent";
import MainSalesChatbot from "../Dashboard/Userpages/MainSalesChatbot";

function SignUp() {
  const [selectedPlan, setSelectedPlan] = useState(null);
  const [plans, setPlans] = useState([]);
  const [formData, setFormData] = useState({
    firstname: "",
    email: "",
    password: "",
    confirmpassword: "",
    promocode: "",
    selectedPlan: "",
    phone_number: "",
    whatsapp_number: ""
  });
  const navigate = useNavigate();

  useEffect(() => {
    const fetchPlans = async () => {
      try {
        const response = await axios.get(`${BASE_URL}/getsubscription`);
        if (response.data && response.data.data) {
          setPlans(response.data.data);
        }
      } catch (error) {
        console.error("Error fetching plans:", error);
      }
    };
    fetchPlans();
  }, []);

  const handleChange = (e) => {
    setFormData({
      ...formData,
      [e.target.name]: e.target.value,
    });
  };

  const handleSubmit = async (e) => {
    e.preventDefault();

    if (formData.password !== formData.confirmpassword) {
      toast.error("Passwords do not match");
      return;
    }

    if (!selectedPlan) {
      toast.error("Please select a plan before signing up");
      return;
    }

    try {
      const response = await axios.post(`${BASE_URL}/auth/signup`, {
        ...formData,
        selectedPlan: selectedPlan
      });

      const id = response.data.data.id;
      localStorage.setItem("signupData", JSON.stringify(response.data.data));

      if (response.data.success || response.status === 200) {
        toast.success(response.data.message || "Signup successful!", {
          onClose: () => navigate(`/checkout/${id}`)
        });
        setTimeout(() => navigate(`/checkout/${id}`), 3000);
      }
    } catch (error) {
      console.error("Signup Error:", error);
      toast.error(error.response?.data?.message || "Error signing up. Please try again.");
    }
  };

  return (
    <div className="dark-signup-page container">
      <ToastContainer position="top-right" autoClose={3000} hideProgressBar={false} />
      <div className="dark-signup-container container">
        <button className="btn btn-primary">
          <Link to="/hero"><i className="fa-solid fa-left-long me-2"></i> Home</Link>
        </button>
        <div className="row">
          <div className="col-sm-6 ">
            <h1 style={{ color: "#fcd34d", margin: '20px' }}>Select a Plan</h1>
            <div className="plans-container2 row">
              {plans.length > 0 ? (
                plans.map((plan) => (
                  <div
                    key={plan.plan_name}
                    className={`plan-card col-sm-9 mt-3 ${selectedPlan === plan.plan_name ? 'selected' : ''}`}
                    onClick={() => setSelectedPlan(plan.plan_name)}>
                    <h2 style={{ color: "#fcd34d", fontSize: "20px" }}>{plan.plan_name}</h2>
                    <span style={{ color: "white", fontSize: "16px" }}>Price:</span>
                    <div className="price" style={{ fontSize: "24px" }}> {plan.original_price} TL</div>
                    {(plan.plan_name.toLowerCase().includes("month") && plan.plan_name.includes("1")) || plan.plan_name.toLowerCase().includes("30 days") ? (
                      <span style={{ color: "#fcd34d", fontSize: "14px" }}>
                        🎯 30 day challenge included
                      </span>
                    ) : null}
                  </div>
                ))
              ) : (
                <p style={{ color: "#fcd34d" }}>Loading plans...</p>
              )}
            </div>
          </div>

          <div className="dark-form-section col-sm-6 mt-3">
            <h1 className="text-yellow">Sign Up</h1>
            <p className="dark-subtitle">
              Expand your mind with curated summaries and personalized learning!
            </p>
            <form onSubmit={handleSubmit} className="dark-signup-form">
              <div className="dark-form-group">
                <input
                  type="text"
                  name="firstname"
                  placeholder="First Name"
                  value={formData.firstname}
                  onChange={handleChange}
                  required
                  className="dark-input"
                />
              </div>
              <div className="dark-form-group">
                <input
                  type="email"
                  name="email"
                  placeholder="Email"
                  value={formData.email}
                  onChange={handleChange}
                  required
                  className="dark-input"
                />
              </div>
              <div className="dark-form-group">
                <input
                  type="text"
                  name="phone_number"
                  placeholder="Phone Number (e.g., +90...)"
                  value={formData.phone_number}
                  onChange={handleChange}
                  required
                  className="dark-input"
                />
              </div>
              <div className="dark-form-group">
                <input
                  type="text"
                  name="whatsapp_number"
                  placeholder="WhatsApp Number (Optional)"
                  value={formData.whatsapp_number}
                  onChange={handleChange}
                  className="dark-input"
                />
              </div>
              <div className="dark-form-group">
                <input
                  type="password"
                  name="password"
                  placeholder="Password"
                  value={formData.password}
                  onChange={handleChange}
                  required
                  className="dark-input"
                />
              </div>
              <div className="dark-form-group">
                <input
                  type="password"
                  name="confirmpassword"
                  placeholder="Confirm Password"
                  value={formData.confirmpassword}
                  onChange={handleChange}
                  required
                  className="dark-input"
                />
              </div>
              <div className="dark-form-group">
                <input
                  type="text"
                  name="promocode"
                  placeholder="Promo Code"
                  value={formData.promocode}
                  onChange={handleChange}
                  className="dark-input"
                />
              </div>
              <Link to="/login" style={{ color: "goldenrod" }}>You already have an account? </Link>
              <button
                type="submit"
                style={{ width: "100%" }}
                className="dark-get-started-btn"
              >
                Get started
              </button>
            </form>
          </div>
        </div>
        <SignupContent />
      </div>
    </div>
  );
}

export default SignUp;
