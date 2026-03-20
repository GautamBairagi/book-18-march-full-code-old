import React from 'react';
import DAEB7A1 from "../assets/DAEB7A1.jpg"
import DALLE2_1 from "../assets/DALLE2_1.jpg"
import b from "../assets/VIDEO 1.mp4"
import c from "../assets/VIDEO 2.mp4"
import d from "../assets/VIDEO 3.mp4"
import e from "../assets/VIDEO 4.mp4"
import f from "../assets/VIDEO 5.mp4"
import g from "../assets/VIDEO 6.mp4"
import h from "../assets/VIDEO 7.mp4"
import j from "../assets/VIDEO 8.mp4"
import Header from "../component/Header"
import { Link } from 'react-router-dom';
import Footer from '../component/Footer';
import Testimonial from '../component/Testimonial';
import Chatbot from '../Dashboard/Chatbot';
import MainSalesChatbot from '../Dashboard/Userpages/MainSalesChatbot';
import ReviewSlider from '../component/ReviewSlider';
import Faqs from './Faqs';
const Hero = () => {
  const features = [
    {
      title: "AI-Powered Life Coach",
      description: "Speed up your learning and implement key principles with personalized AI guidance"
    },
    {
      title: "Audio Summaries",
      description: "Access concentrated wisdom from life-changing books in minutes"
    },
    {
      title: "30-Day Transformation",
      description: "Follow our proven system to achieve lasting change in just 30 days"
    }
  ];
  const transformationFeatures = [
    " Curated wisdom from the best personal growth books",
    " 6-minute daily insights and micro-lessons",
    "AI-powered coaching and feedback",
    " Tools to turn knowledge into real-life transformation"
  ];

  const perfact = [
    " Those who want to regain focus in the age of distraction",
    "People who struggle to finish books or build habits",
    "Anyone looking to grow personally and professionally",
    "Individuals preparing for the AI-driven future"
  ];

  const wokinglife = [
    " 6-minute daily podcast to start your day",
    "  20-minute full summary in the app",
    " 5-question quiz after each book",
    " AI Life Coach reflection and feedback"
  ];

  const motivation = [
    "Action-based learning, not passive reading",
    "  AI-guided reflection and real progress",
    " A clear system for discipline and consistency",
    " Transformative wisdom, not just motivation"
  ];

  return (
    <>
      <Header />
      <div className="hero-section" >
        <div className="hero-content">
          <div className="text-content">
            <h1 className="hero-title">Awaken Your Future in 30 Days</h1>
            <p className="hero-description">
              Step into the world of 2035 — a world transformed by AI.
              Some lost focus, while others evolved with discipline and wisdom.
              Join the Smart Life Academy 30-Day Challenge to learn how to grow, adapt, and build the life you truly deserve.
              Each day, receive a 6-minute life-changing idea from the best self-development books and prepare your mind for the AI era.
              Your transformation starts today.
            </p>
            <Link to={"/signup"}>
              <button className="cta-button" style={{ marginTop: 16 }}>
                Start My 30-Day Journey
              </button>
            </Link>
          </div>
          <div className="hero-image">
            <video autoPlay loop muted playsInline>
              <source src={b} type="video/mp4" />
              Your browser does not support the video tag.
            </video>

          </div>
        </div>
      </div>
      {/* testimonial section start */}
      <Testimonial />
      {/* Feature Cards */}
      {/* <div className="features-container">
        {features.map((feature, index) => (
          <div key={index} className="feature-card">
            <h3 className="feature-title">{feature.title}</h3>
            <p className="feature-description">{feature.description}</p>
          </div>
        ))}
      </div> */}

      {/* Previous sections remain unchanged */}
      <section className="transformation-section">


        <h2 className="financial-title mb-12">What is SLA?</h2>
        <div className="transformation-container">
          <div className="transformation-content">
            <h2 className="section-title">What Is Smart Life Academy?</h2>
            <p className="section-description">
              Smart Life Academy is not just an app — it’s a bridge between knowledge and action.
              We gather the timeless wisdom of the world’s best self-development books and turn them into short, daily lessons designed for the AI era.
              Each day, you’ll receive a 6-minute book summary and practical guidance from your AI-powered Life Coach.
              It’s like a gym for your mind — helping you learn faster, think clearer, and live smarter.
            </p>
            <h2 className='font-bold text-lg text-white mb-2'>Program Highlights:</h2>

            <div className="features-list">
              {transformationFeatures.map((feature, index) => (
                <div key={index} className="feature-item">
                  <span className="checkmark">✓</span>
                  <span>{feature}</span>
                </div>
              ))}
            </div>
            {/* <Link to={"/signup"}>
              <button className="cta-button">
                Start My 30-Day Journey
              </button></Link> */}
          </div>




          <div className="transformation-image">
            <video autoPlay loop muted playsInline>
              <source src={c} type="video/mp4" />
              Your browser does not support the video tag.
            </video>
          </div>





        </div>
      </section>
      {/* Other sections remain unchanged */}

      {/* FinancialFreedom */}
      <section className="financial-section">
        <div className="financial-content">
          <h2 className="financial-title">Who Is Smart Life Academy For?</h2>
          <div className="financial-image-container">
            <source src={d} type="video/mp4" />
            <video autoPlay loop muted playsInline>
              <source src={d} type="video/mp4" />
              Your browser does not support the video tag.
            </video>
          </div>
          <div className="financial-description-container">
            <p className="hero-description">
              Smart Life Academy is designed for people who want to grow but struggle to stay consistent.
              It’s not for gurus or book addicts — it’s for real people who start something but can’t finish it, who lose hours scrolling on their phones, and who want to take back control of their focus.
              Whether you’re a student, professional, or entrepreneur, this system helps you rebuild discipline, sharpen your mind, and turn small daily actions into lifelong progress.
            </p>
            <h2 className='font-bold text-lg text-white mb-2 text-start'>Perfect For:</h2>

            <div className="features-list">
              {perfact.map((feature, index) => (
                <div key={index} className="feature-item">
                  <span className="checkmark">✓</span>
                  <span>{feature}</span>
                </div>
              ))}
            </div>

            <Link to={"/signup"}>
              <button className="btn btn-primary mt-4">
                Start Your 30-Day Challenge
              </button></Link>
          </div>
        </div>
      </section>



      {/* UnlockPotential */}
      <section className="unlock-section">
        <div className="unlock-container">
          <div className="unlock-content">
            <h2 className="unlock-title">How Does Smart Life Academy Work?</h2>
            <p className="unlock-description">
              The system is simple — yet life-changing.
              Every morning, you’ll receive a 6-minute podcast with a powerful idea from one of the world’s top personal growth books.
              Inside the app, you can explore the full 20-minute summary, take a quick quiz, and reflect with your AI-powered Life Coach.
              In just 15–20 minutes a day, you’ll turn ideas into habits, and habits into transformation.
              Learn smarter, not harder — your daily routine becomes your growth engine
            </p>

            <h2 className='font-bold text-lg text-white mb-2 text-start'>Perfect For:</h2>

            <div className="features-list">
              {wokinglife.map((feature, index) => (
                <div key={index} className="feature-item">
                  <span className="checkmark">✓</span>
                  <span>{feature}</span>
                </div>
              ))}
            </div>

            <Link to={"/signup"}>
              <button className="start-button">
                Start Your Daily Growth Journey
              </button></Link>
          </div>
          <div className="book-image">
            <video autoPlay loop muted playsInline>
              <source src={e} type="video/mp4" />
              Your browser does not support the video tag.
            </video>
          </div>
        </div>
      </section>


      {/* why is this program unique  */}
      <section className="unlock-section">
        <div className="unlock-container">
          <div className="book-image">
            <video autoPlay loop muted playsInline>
              <source src={f} type="video/mp4" />
              Your browser does not support the video tag.
            </video>
          </div>
          <div className="unlock-content">
            <h2 className="unlock-title"> Why Is Smart Life Academy Different?</h2>
            <p className="unlock-description">
              Most people read motivation, but never take action.
              Smart Life Academy bridges that gap — turning daily insights into real transformation.
              While others give you inspiration, we give you structure.
              Each lesson is designed to not just teach you what to think, but how to apply it — guided by your personal AI Life Coach.
              Here, knowledge becomes discipline, and discipline becomes freedom.
              That’s what makes Smart Life Academy truly different.
            </p>

            <h2 className='font-bold text-lg text-white mb-2 text-start'>Perfect Benefits:</h2>

            <div className="features-list">
              {motivation.map((feature, index) => (
                <div key={index} className="feature-item">
                  <span className="checkmark">✓</span>
                  <span>{feature}</span>
                </div>
              ))}
            </div>

            <Link to={"/signup"}>
              <button className="start-button">
                Start My Transformation
              </button></Link>
          </div>

        </div>
      </section>



      {/* what 30 days chlanges section */}
      <section className="unlock-section">
        <div className="unlock-container">

          <div className="unlock-content">
            <h2 className="unlock-title"> The 30-Day Challenge: Your Path to Transformation</h2>
            <p className="unlock-description">
              Real change doesn’t happen overnight — it happens in small, consistent steps.
              The Smart Life Academy 30-Day Challenge helps you build focus, discipline, and lifelong habits.
              Each day, you’ll receive a 6-minute podcast with a life-changing idea from a powerful book.
              Complete all 30 and unlock 11 months of free access to continue your journey.
              This is more than a challenge — it’s your commitment to a smarter, stronger, and more focused version of yourself.


              <h2 className='text-white mt-3 text-bold'>Challenge Highlights:</h2>
              <br />
              ✅ 30 days, 30 books, 30 life-changing ideas
              <br />

              ✅ Daily AI-guided lessons and reflection
              <br />

              ✅Build focus, consistency, and clarity
              <br />
              ✅ Complete the challenge → get 11 months free
            </p>
            <Link to={"/signup"}>
              <button className="start-button">
                Start My 30-Day Challenge
              </button></Link>
          </div>
          <div className="book-image">
            <video autoPlay loop muted playsInline>
              <source src={g} type="video/mp4" />
              Your browser does not support the video tag.
            </video>
          </div>
        </div>
      </section>



      {/* how you can make money to  */}
      <section className="unlock-section">
        <div className="unlock-container">
          <div className="book-image">
            <video autoPlay loop muted playsInline>
              <source src={h} type="video/mp4" />
              Your browser does not support the video tag.
            </video>
          </div>
          <div className="unlock-content">
            <h2 className="unlock-title">How You Can Make Money Too</h2>

            <p className="unlock-description">
              At Smart Life Academy, growth doesn’t stop at learning — it extends to earning.
              When you share the program with your friends, they get 20% off, and you earn 20% commission every month they stay subscribed.
              It’s our way of rewarding you for helping others grow.
              The more you share, the more you earn — all while spreading wisdom and impact.
              Turn your personal growth journey into a meaningful source of income.
            </p>

            <h2 className='text-white text-bold mb-2'>Program Highlights:</h2>
            <div className="features-list">
              <span className="feature-item">
                <span className="checkmark">✅ </span>
                <span>20% discount for your friends</span>
              </span>
              <span className="feature-item">
                <span className="checkmark">✅ </span>
                <span> 20% monthly commission for you</span>
              </span>
              <span className="feature-item">
                <span className="checkmark">✅ </span>
                <span>No limits — the more you share, the more you earn</span>
              </span>
              <span className="feature-item">
                <span className="checkmark">✅ </span>
                <span>Learn, grow, and prosper together</span>
              </span>
            </div>

            <Link to={"/signup"}>
              <button className="start-button">
                Join & Start Earning
              </button></Link>
          </div>

        </div>
      </section>
      <section className="unlock-section">
        <div className="unlock-container">

          <div className="unlock-content">
            <h2 className="unlock-title">Your Future Starts Today</h2>

            <p className="unlock-description">
              When you look back years from now, you’ll realize the real power wasn’t in technology — it was in your decision to grow.
              Smart Life Academy invites you to step into the future prepared, focused, and confident.
              You don’t need more time — you need direction.
              With 30 days of guided wisdom, AI coaching, and daily growth, you can reshape your habits, mindset, and destiny.
              The question isn’t “Can you change?”
              It’s “When will you start?”
            </p>
            <Link to={"/signup"}>
              <button className="start-button">
                Start My Transformation Today
              </button></Link>
          </div>
          <div className="book-image">
            <video autoPlay loop muted playsInline>
              <source src={j} type="video/mp4" />
              Your browser does not support the video tag.
            </video>
          </div>
        </div>
      </section>

      <Faqs />

      <section id="call-to-action" class="text-center bg-dark text-white py-5">
        <div class="container">

          <h2 className="unlock-title">Join Our Program Now!</h2>
          <p class="lead mt-3 unlock-description">
            Unlock your full potential with our AI-powered learning system. <br /> Take the
            <strong>30-Day Challenge</strong>, grow with a  supportive community, <br /> and start
            earning while learning. Your journey towards success begins today!
          </p>
          <Link to={"/signup"}>
            <button className="start-button mt-3">
              Join Now
            </button></Link>
        </div>
      </section>


      {/* <MainSalesChatbot/> */}

      <Footer />


    </>

  );
};

export default Hero;