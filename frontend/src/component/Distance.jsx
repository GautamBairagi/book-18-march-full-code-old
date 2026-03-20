
import React, { useState } from "react";
import Header from "./Header";

export default function DistanceSalesAgreement({ initialLang = "en" }) {
  const [lang, setLang] = useState(initialLang);
  const [open, setOpen] = useState({});

  const toggle = (key) => setOpen((s) => ({ ...s, [key]: !s[key] }));

  const Section = ({ keyName, title, children }) => (
    <div
      key={keyName}
      className="mb-3 rounded-4 shadow-sm"
      style={{
        backgroundColor: "#111",
        border: "1px solid rgba(255,215,0,0.15)",
      }}
    >
      <button
        onClick={() => toggle(keyName)}
        className="btn w-100 text-start d-flex justify-content-between align-items-center px-4 py-3 rounded-top"
        style={{
          color: "#FFD700",
          backgroundColor: "transparent",
          fontWeight: "600",
          fontSize: "1.05rem",
          borderBottom: open[keyName] ? "1px solid rgba(255,215,0,0.1)" : "none",
        }}
      >
        <span>{title}</span>
        <span
          className="text-light fw-bold"
          style={{
            fontSize: "1.2rem",
            transition: "transform 0.3s",
            transform: open[keyName] ? "rotate(180deg)" : "rotate(0deg)",
          }}
        >
          {open[keyName] ? "−" : "+"}
        </span>
      </button>

      {open[keyName] && (
        <div
          className="px-4 pb-4 pt-2 text-white-50"
          style={{
            fontSize: "0.95rem",
            lineHeight: "1.7",
            letterSpacing: "0.3px",
          }}
        >
          {children}
        </div>
      )}
    </div>
  );

  // English Version
  const English = (
    <>
      <h2
        className="fw-bold mb-2"
        style={{ color: "#FFD700", fontSize: "1.75rem" }}
      >
        Distance Sales Agreement – Smart Life Academy
      </h2>
      <p className="text-secondary mb-4 small">Last Updated: October 11, 2025</p>

      <p className="text-white-50 mb-4" style={{ lineHeight: "1.7" }}>
        This Distance Sales Agreement (“Agreement”) has been prepared in
        accordance with the Regulation on Distance Contracts under the Consumer
        Protection Law No. 6502. It defines the mutual rights and obligations
        between the buyer (“User”) and Smart Life Academy.
      </p>

      <Section keyName="seller" title="1. Seller Information">
        <p><strong>Company:</strong> Smart Life Academy</p>
        <p><strong>Website:</strong> https://smartlifeacademy.io</p>
        <p><strong>Email:</strong> support@smartlifeacademy.io</p>
      </Section>

      <Section keyName="subject" title="2. Subject of the Agreement">
        <p>
          This Agreement covers the sale and delivery of digital educational
          content, online book summaries, and AI-assisted coaching services
          provided by Smart Life Academy.
        </p>
      </Section>

      <Section keyName="delivery" title="3. Service Delivery and Access">
        <ul>
          <li>Instant access granted after secure payment via İyzico.</li>
          <li>Includes access to book summaries, AI chatbot, and course materials.</li>
          <li>Access remains valid for the purchased duration unless canceled.</li>
        </ul>
      </Section>

      <Section keyName="renewal" title="4. Membership Renewal">
        <ul>
          <li>Renews automatically unless canceled before renewal date.</li>
          <li>Members failing to complete the 30-Day Challenge auto-renew for 1 month.</li>
        </ul>
      </Section>

      <Section keyName="price" title="5. Price and Payment">
        <ul>
          <li>All prices are in Turkish Lira (TL) and include VAT.</li>
          <li>Payments are securely processed through İyzico.</li>
          <li>Referral and promo code discounts apply where available.</li>
        </ul>
      </Section>

      <Section keyName="withdrawal" title="6. Right of Withdrawal">
        <ul>
          <li>
            No withdrawal is possible after instant digital delivery, as stated
            in Article 15 of the Distance Contracts Regulation.
          </li>
          <li>No refunds are available once access has been granted.</li>
        </ul>
      </Section>

      <Section keyName="dispute" title="7. Dispute Resolution">
        <p>
          Governed by Turkish law. Disputes are handled by Consumer Arbitration
          Committees or Consumer Courts based on the location of the buyer.
        </p>
      </Section>
    </>
  );

  // Turkish Version
  const Turkish = (
    <>
      <h2
        className="fw-bold mb-2"
        style={{ color: "#FFD700", fontSize: "1.75rem" }}
      >
        Mesafeli Satış Sözleşmesi – Smart Life Academy
      </h2>
      <p className="text-secondary mb-4 small">Son Güncelleme: 11 Ekim 2025</p>

      <p className="text-white-50 mb-4" style={{ lineHeight: "1.7" }}>
        Bu Mesafeli Satış Sözleşmesi (“Sözleşme”), 6502 sayılı Tüketicinin
        Korunması Hakkında Kanun ve Mesafeli Sözleşmeler Yönetmeliği uyarınca
        hazırlanmıştır. Alıcı (“Kullanıcı”) ile Smart Life Academy arasındaki
        hak ve yükümlülükleri belirler.
      </p>

      <Section keyName="seller_tr" title="1. Satıcı Bilgileri">
        <p><strong>Unvan:</strong> Smart Life Academy</p>
        <p><strong>Web Sitesi:</strong> https://smartlifeacademy.io</p>
        <p><strong>E-posta:</strong> support@smartlifeacademy.io</p>
      </Section>

      <Section keyName="subject_tr" title="2. Sözleşmenin Konusu">
        <p>
          Bu sözleşme, Smart Life Academy tarafından sunulan dijital eğitim
          içeriklerinin ve yapay zekâ destekli hizmetlerin satış ve teslimatını
          kapsar.
        </p>
      </Section>

      <Section keyName="delivery_tr" title="3. Hizmet Teslimi ve Erişim">
        <ul>
          <li>İyzico aracılığıyla güvenli ödeme sonrası anında erişim sağlanır.</li>
          <li>Tüm içerikler dijital ortamda sunulur.</li>
          <li>Üyelik süresi seçilen plan kadar geçerlidir.</li>
        </ul>
      </Section>

      <Section keyName="renewal_tr" title="4. Üyelik Yenilemesi">
        <ul>
          <li>Üyelikler, kullanıcı iptal etmedikçe otomatik yenilenir.</li>
          <li>30 Gün 30 Kitap Mücadelesi tamamlanmazsa bir ay daha uzatılır.</li>
        </ul>
      </Section>

      <Section keyName="withdrawal_tr" title="5. Cayma Hakkı">
        <ul>
          <li>
            Dijital hizmetlere anında erişim sağlandığı için cayma hakkı yoktur.
          </li>
          <li>Ödeme sonrası iade yapılamaz.</li>
        </ul>
      </Section>
    </>
  );

  return (
    <div
      className="container-fluid py-5"
      style={{
        background: "linear-gradient(180deg, #000000 0%, #0d0d0d 100%)",
        minHeight: "100vh",
      }}
    >
      <div
        className="container px-4 py-5 rounded-4 shadow-lg"
        style={{
          backgroundColor: "#0a0a0a",
          maxWidth: "950px",
          border: "1px solid rgba(255,215,0,0.2)",
        }}
      >
        {/* Header */}
        <Header />

        <div className="d-flex justify-content-between align-items-center mb-5 border-bottom pb-3">
          <div>
            <h1
              className="fw-bold mb-1"
              style={{ color: "#FFD700", fontSize: "2rem" }}
            >
              Distance Sales Agreement
            </h1>
            <span className="text-light small">
              Smart Life Academy – Digital Services
            </span>
          </div>

          {/* <div className="btn-group" role="group" aria-label="Language toggle">
            <button
              className={`btn btn-sm ${
                lang === "en" ? "btn-warning text-black" : "btn-outline-light"
              }`}
              onClick={() => setLang("en")}
            >
              English
            </button>
            <button
              className={`btn btn-sm ${
                lang === "tr" ? "btn-warning text-black" : "btn-outline-light"
              }`}
              onClick={() => setLang("tr")}
            >
              Türkçe
            </button>
          </div> */}
        </div>

        {/* Content */}
        <div>{lang === "en" ? English : Turkish}</div>

        {/* Footer */}
        <div className="text-center mt-5 pt-4 border-top border-secondary">
          <p className="text-white-50 small mb-1">
            Need help? Contact{" "}
            <a
              href="mailto:support@smartlifeacademy.io"
              className="text-decoration-none"
              style={{ color: "#FFD700" }}
            >
              support@smartlifeacademy.io
            </a>
          </p>
          <a
            href="https://smartlifeacademy.io"
            target="_blank"
            rel="noreferrer"
            className="text-decoration-none"
            style={{ color: "#FFD700", fontSize: "0.9rem" }}
          >
            smartlifeacademy.io
          </a>
        </div>
      </div>
    </div>
  );
}

