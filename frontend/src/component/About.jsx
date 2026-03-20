


import React, { useState } from "react";
import Header from "./Header";
import "./AboutPage.css";

export default function AboutPage() {
  const [lang, setLang] = useState("en");

  const handlePrint = () => window.print();

  return (
    <div className="about-wrapper bg-dark text-light py-5">
      {/* HEADER */}
      <Header />

      <div className="container mt-4">
        {/* Top Controls */}
        <div className="d-flex flex-column flex-md-row justify-content-between align-items-center mb-4">
          <div className="text-center text-md-start">
            <h1 className="fw-bold text-yellow mb-1 display-6">
              {lang === "en" ? "About Smart Life Academy" : "Hakkımızda"}
            </h1>
            <p className="text-secondary">
              {lang === "en"
                ? "Empowering growth through knowledge & AI."
                : "Bilgi ve yapay zekâ ile kişisel gelişim."}
            </p>
          </div>

          {/* <div className="d-flex gap-2 mt-3 mt-md-0">
            <div className="btn-group" role="group">
              <button
                className={`btn btn-sm ${
                  lang === "en"
                    ? "btn-yellow text-dark fw-semibold"
                    : "btn-outline-yellow text-yellow fw-semibold"
                }`}
                onClick={() => setLang("en")}
              >
                English
              </button>
              <button
                className={`btn btn-sm ${
                  lang === "tr"
                    ? "btn-yellow text-dark fw-semibold"
                    : "btn-outline-yellow text-yellow fw-semibold"
                }`}
                onClick={() => setLang("tr")}
              >
                Türkçe
              </button>
            </div>

            <button
              className="btn btn-sm btn-outline-yellow fw-semibold"
              onClick={handlePrint}
            >
              🖨 Print / Save PDF
            </button>
          </div> */}
        </div>

        {/* MAIN CONTENT CARD */}
        <div className="card about-card shadow-lg border-0 bg-black rounded-4">
          <div className="card-body p-4 p-md-5">
            {lang === "en" ? (
              <>
                <section className="mb-5">
                  <h3 className="section-heading text-yellow mb-3">
                    Who We Are
                  </h3>
                  <p className="lh-lg text-light opacity-90">
                    <strong>Smart Life Academy</strong> is a modern personal
                    growth platform helping individuals transform their lives
                    through daily book summaries, interactive learning, and
                    AI-powered life coaching.
                  </p>
                  <p className="lh-lg text-secondary">
                    Our mission is to make personal growth{" "}
                    <strong>simple, structured, and inspiring</strong> —
                    empowering people globally to achieve clarity, purpose, and
                    success.
                  </p>
                  <p className="lh-lg text-secondary">
                    Members enjoy access to curated{" "}
                    <strong>audio and flipbook summaries</strong> of world-class
                    books, reflection tools, and SmartCoachAI — a digital mentor
                    for continuous learning.
                  </p>
                  <p className="lh-lg text-secondary">
                    The Smart Life Academy team includes passionate educators,
                    developers, and creators who believe that{" "}
                    <em>wisdom should be accessible to everyone</em>.
                  </p>
                </section>

                <section className="mb-5">
                  <h5 className="text-yellow fw-bold mb-2">Our Vision</h5>
                  <p className="lh-lg text-secondary">
                    To empower individuals to live{" "}
                    <strong>
                      happier, healthier, and more meaningful lives
                    </strong>{" "}
                    through lifelong learning and AI-driven guidance.
                  </p>
                </section>

                <section>
                  <h5 className="text-yellow fw-bold mb-2">
                    Contact Information
                  </h5>
                  <p className="lh-lg mb-0">
                    🌐{" "}
                    <a
                      href="https://smartlifeacademy.io"
                      className="text-yellow text-decoration-none fw-semibold"
                      target="_blank"
                      rel="noreferrer"
                    >
                      smartlifeacademy.io
                    </a>
                    <br />
                    📧{" "}
                    <a
                      href="mailto:support@smartlifeacademy.io"
                      className="text-yellow text-decoration-none fw-semibold"
                    >
                      support@smartlifeacademy.io
                    </a>
                  </p>
                </section>
              </>
            ) : (
              <>
                <section className="mb-5">
                  <h3 className="section-heading text-yellow mb-3">Biz Kimiz</h3>
                  <p className="lh-lg text-light opacity-90">
                    <strong>Smart Life Academy</strong>, bireylerin kişisel
                    gelişimlerine katkıda bulunmak amacıyla kurulmuş dijital bir
                    eğitim ve farkındalık platformudur.
                  </p>
                  <p className="lh-lg text-secondary">
                    Üyelerimize dünyaca ünlü kitap özetlerini sesli ve flipbook
                    formatında sunuyoruz. Ayrıca yapay zekâ destekli koçumuz{" "}
                    <strong>SmartCoachAI</strong> ile öğrenim sürecini
                    kişiselleştiriyoruz.
                  </p>
                  <p className="lh-lg text-secondary">
                    Amacımız, kişisel gelişimi herkes için{" "}
                    <strong>erişilebilir, kolay ve motive edici</strong> hale
                    getirmektir.
                  </p>
                  <p className="lh-lg text-secondary">
                    Smart Life Academy ekibi; eğitim, teknoloji ve girişimcilik
                    alanlarında uzman kişilerden oluşmaktadır.
                  </p>
                </section>

                <section className="mb-5">
                  <h5 className="text-yellow fw-bold mb-2">Vizyonumuz</h5>
                  <p className="lh-lg text-secondary">
                    İnsanlara, daha sağlıklı, mutlu ve anlamlı bir yaşam için{" "}
                    <strong>bilgiye dayalı dönüşüm</strong> fırsatları sunmak.
                  </p>
                </section>

                <section>
                  <h5 className="text-yellow fw-bold mb-2">İletişim Bilgileri</h5>
                  <p className="lh-lg mb-0">
                    🌐{" "}
                    <a
                      href="https://smartlifeacademy.io"
                      className="text-yellow text-decoration-none fw-semibold"
                      target="_blank"
                      rel="noreferrer"
                    >
                      smartlifeacademy.io
                    </a>
                    <br />
                    📧{" "}
                    <a
                      href="mailto:support@smartlifeacademy.io"
                      className="text-yellow text-decoration-none fw-semibold"
                    >
                      support@smartlifeacademy.io
                    </a>
                  </p>
                </section>
              </>
            )}
          </div>
        </div>

        {/* FOOTER */}
        <div className="text-center text-secondary small mt-5">
          © {new Date().getFullYear()} Smart Life Academy. All rights reserved.
        </div>
      </div>
    </div>
  );
}
