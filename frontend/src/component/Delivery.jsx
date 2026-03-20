
import React, { useState } from "react";
import Header from "./Header";

export default function DeliveryReturnPolicy({ initialLang = "en" }) {
  const [lang, setLang] = useState(initialLang);

  const Section = ({ number, title, children }) => (
    <div
      className="p-4 mb-4 rounded-4 shadow-sm"
      style={{
        backgroundColor: "#111",
        border: "1px solid rgba(255,215,0,0.25)", // metallic-gold border
        boxShadow: "0 0 18px rgba(255,215,0,0.15)",
      }}
    >
      <h5
        className="fw-semibold mb-3"
        style={{
          color: "#FFD700", // metallic gold
          fontSize: "1.15rem",
          letterSpacing: "0.5px",
        }}
      >
        {number}. {title}
      </h5>
      <div
        className="text-white-50"
        style={{
          fontSize: "0.95rem",
          lineHeight: "1.7",
          letterSpacing: "0.3px",
        }}
      >
        {children}
      </div>
    </div>
  );

  const linkStyle = {
    color: "#FFD700", // bright yellow
    textDecoration: "none",
    transition: "color 0.3s",
  };

  const hoverEffect = (e, color) => (e.target.style.color = color);

  const English = (
    <>
      <h2
        className="fw-bold mb-2"
        style={{ color: "#FFD700", fontSize: "1.75rem" }}
      >
        Delivery & Return Policy – Smart Life Academy
      </h2>
      <p className="text-secondary mb-4 small">Last Updated: October 11, 2025</p>

      <p className="text-white-50 mb-5" style={{ lineHeight: "1.7" }}>
        Thank you for choosing Smart Life Academy. Since our services are
        entirely digital, all memberships, course materials, and book summaries
        are delivered instantly after a successful payment.
      </p>

      <Section number="1" title="Digital Delivery">
        <ul>
          <li>
            Upon completing payment through our secure partner İyzico, users
            gain immediate access to the member dashboard.
          </li>
          <li>
            All content (book summaries, audio lessons, SmartCoachAI chatbot, and
            challenge tracking) is accessible online via the user’s account.
          </li>
          <li>No physical products are shipped or delivered.</li>
        </ul>
      </Section>

      <Section number="2" title="Membership Renewal">
        <ul>
          <li>
            Memberships renew automatically at the end of the billing period
            unless canceled by the user.
          </li>
          <li>
            Members who do not complete the 30-Day 30-Book Challenge within 30
            days are automatically re-enrolled for one additional month.
          </li>
          <li>
            Users can cancel any time from the “Settings” section before renewal
            date.
          </li>
        </ul>
      </Section>

      <Section number="3" title="Refund Policy">
        <ul>
          <li>
            Because our platform includes referral commissions and instant
            access, we maintain a strict no-refund policy.
          </li>
          <li>
            Once payment is processed and access is granted, no partial or full
            refund is available.
          </li>
          <li>
            This ensures fairness for both users and referrers in our system.
          </li>
        </ul>
      </Section>

      <Section number="4" title="Free Membership Periods">
        <ul>
          <li>
            Users who complete the 30-Day 30-Book Challenge receive 11 months of
            free access.
          </li>
          <li>During this free period, no charges occur.</li>
          <li>
            After the free period, membership renews to a 1-month plan unless
            canceled.
          </li>
        </ul>
      </Section>

      <Section number="5" title="Support and Questions">
        <p>
          For any technical or billing issues, please contact our support team
          at{" "}
          <a
            href="mailto:support@smartlifeacademy.io"
            style={linkStyle}
            onMouseEnter={(e) => hoverEffect(e, "#FFD700")}
            onMouseLeave={(e) => hoverEffect(e, "#FFD700")}
          >
            support@smartlifeacademy.io
          </a>
          .<br />
          Our team will review and respond within 24–48 hours.
        </p>
        <p className="mt-3 mb-0">
          Smart Life Academy
          <br />
          <a
            href="https://smartlifeacademy.io"
            style={linkStyle}
            onMouseEnter={(e) => hoverEffect(e, "#FFD700")}
            onMouseLeave={(e) => hoverEffect(e, "#FFD700")}
          >
            https://smartlifeacademy.io
          </a>
        </p>
      </Section>
    </>
  );

  const Turkish = (
    <>
      <h2
        className="fw-bold mb-2"
        style={{ color: "#FFD700", fontSize: "1.75rem" }}
      >
        Teslimat ve İade Politikası – Smart Life Academy
      </h2>
      <p className="text-secondary mb-4 small">Son Güncelleme: 11 Ekim 2025</p>

      <p className="text-white-50 mb-5" style={{ lineHeight: "1.7" }}>
        Smart Life Academy’yi tercih ettiğiniz için teşekkür ederiz. Tüm
        hizmetler dijital olarak sunulduğundan, üyelikler ve içerikler ödeme
        tamamlanır tamamlanmaz çevrimiçi olarak teslim edilir.
      </p>

      <Section number="1" title="Dijital Teslimat">
        <ul>
          <li>Ödemeler İyzico altyapısı üzerinden güvenli şekilde alınır.</li>
          <li>
            Ödeme tamamlandıktan sonra kullanıcı, üyelik paneline anında erişim
            kazanır.
          </li>
          <li>
            Kitap özetleri, sesli içerikler, SmartCoachAI sohbet botu ve
            ilerleme takibi dahil tüm hizmetler çevrimiçi sunulur.
          </li>
          <li>Fiziksel ürün gönderimi yapılmaz.</li>
        </ul>
      </Section>

      <Section number="2" title="Üyelik Yenilemesi">
        <ul>
          <li>
            Üyelikler, kullanıcı tarafından iptal edilmediği sürece dönem
            sonunda otomatik olarak yenilenir.
          </li>
          <li>
            30 Gün 30 Kitap Mücadelesini tamamlamayan kullanıcıların üyelikleri
            otomatik olarak yenilenir.
          </li>
          <li>
            Kullanıcılar yenileme tarihinden önce “Ayarlar” bölümünden iptal
            işlemini yapabilir.
          </li>
        </ul>
      </Section>

      <Section number="3" title="İade Politikası">
        <ul>
          <li>
            Dijital içeriklere anında erişim ve komisyon sistemi nedeniyle geri
            ödeme yapılmamaktadır.
          </li>
          <li>
            Ödeme alındıktan ve erişim sağlandıktan sonra kısmi veya tam iade
            mümkün değildir.
          </li>
          <li>
            Bu kural, yönlendirme komisyon sisteminde adaletin korunması
            amacıyla uygulanır.
          </li>
        </ul>
      </Section>

      <Section number="4" title="Ücretsiz Üyelik Dönemleri">
        <ul>
          <li>
            30 Gün 30 Kitap Mücadelesini başarıyla tamamlayan kullanıcılar 11 ay
            ücretsiz erişim hakkı kazanır.
          </li>
          <li>Bu dönemde herhangi bir ücret alınmaz.</li>
          <li>
            11 ay sonunda üyelik iptal edilmezse otomatik olarak 1 aylık plana
            yenilenir.
          </li>
        </ul>
      </Section>

      <Section number="5" title="Destek ve İletişim">
        <p>
          Teknik veya ödeme ile ilgili sorularınız için:{" "}
          <a
            href="mailto:support@smartlifeacademy.io"
            style={linkStyle}
            onMouseEnter={(e) => hoverEffect(e, "#FFD700")}
            onMouseLeave={(e) => hoverEffect(e, "#FFD700")}
          >
            support@smartlifeacademy.io
          </a>
          <br />
          Ekibimiz 24–48 saat içinde dönüş sağlayacaktır.
        </p>
        <p className="mt-3 mb-0">
          Smart Life Academy
          <br />
          <a
            href="https://smartlifeacademy.io"
            style={linkStyle}
            onMouseEnter={(e) => hoverEffect(e, "#FFD700")}
            onMouseLeave={(e) => hoverEffect(e, "#FFD700")}
          >
            https://smartlifeacademy.io
          </a>
        </p>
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
          border: "1px solid rgba(255,215,0,0.25)",
          boxShadow: "0 0 25px rgba(255,215,0,0.2)",
        }}
      >
        <Header />

        <div className="d-flex justify-content-between align-items-center mb-5 border-bottom pb-3 border-secondary">
          <div>
            <h1
              className="fw-bold mb-1"
              style={{ color: "#FFD700", fontSize: "2rem" }}
            >
              Delivery & Return Policy
            </h1>
            <span className="text-light small">
              Smart Life Academy – Digital Services
            </span>
          </div>

          {/* <div className="btn-group" role="group">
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

        <div>{lang === "en" ? English : Turkish}</div>

        <div className="text-center mt-5 pt-4 border-top border-secondary">
          <p className="text-white-50 small mb-1">
            For help, contact{" "}
            <a
              href="mailto:support@smartlifeacademy.io"
              style={linkStyle}
              onMouseEnter={(e) => hoverEffect(e, "#FFD700")}
              onMouseLeave={(e) => hoverEffect(e, "#FFD700")}
            >
              support@smartlifeacademy.io
            </a>
          </p>
          <a
            href="https://smartlifeacademy.io"
            target="_blank"
            rel="noreferrer"
            style={{ ...linkStyle, fontSize: "0.9rem" }}
            onMouseEnter={(e) => hoverEffect(e, "#FFD700")}
            onMouseLeave={(e) => hoverEffect(e, "#FFD700")}
          >
            smartlifeacademy.io
          </a>
        </div>
      </div>
    </div>
  );
}

