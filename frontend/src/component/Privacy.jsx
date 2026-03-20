

import React from "react";
import Header from "./Header";

const PrivacyPolicyPage = () => {
  return (
    <div className="bg-dark text-light py-5">
      {/* Header */}
      <Header />

      {/* Hero Section */}
      <div className="container text-center mb-5 mt-4">
        <h1
          className="display-5 fw-bold mb-2"
          style={{ color: "#FFD700" }} // Metallic Gold
        >
          Privacy Policy
        </h1>
        <p className="text-secondary">Last Updated: October 11, 2025</p>
        <div
          className="mx-auto mt-3"
          style={{ width: "80px", height: "3px", backgroundColor: "#FFF176" }} // Yellow accent
        ></div>
      </div>

      {/* English Version */}
      <div className="container mb-5">
        <div
          className="bg-black rounded-4 p-4 p-md-5 shadow-lg"
          style={{
            boxShadow: "0 0 25px rgba(255, 215, 0, 0.25)", // soft gold glow
            border: "1px solid rgba(255, 215, 0, 0.25)",
          }}
        >
          <h2 className="fw-bold mb-3" style={{ color: "#FFD700" }}>
            Privacy Policy – Smart Life Academy
          </h2>
          <p>
            Smart Life Academy (“we,” “our,” or “us”) operates{" "}
            <a
              href="https://smartlifeacademy.io"
              style={{
                color: "#FFF176",
                textDecoration: "none",
                transition: "color 0.3s",
              }}
              onMouseEnter={(e) => (e.target.style.color = "#FFD700")}
              onMouseLeave={(e) => (e.target.style.color = "#FFF176")}
            >
              smartlifeacademy.io
            </a>{" "}
            and is committed to protecting your privacy. This policy explains
            how we collect, use, and safeguard your data.
          </p>

          {/* Section 1 */}
          <div className="mt-4">
            <h5 className="fw-bold" style={{ color: "#FFD700" }}>
              1. Information We Collect
            </h5>
            <ul className="mt-2">
              <li>Account Information: Name, email, password.</li>
              <li>Payment Information: Securely processed via İyzico or Stripe.</li>
              <li>Referral Data: Promo codes and commission history.</li>
              <li>Usage Data: Book progress and analytics.</li>
              <li>Communication Data: Support emails and messages.</li>
            </ul>
          </div>

          {/* Section 2 */}
          <div className="mt-4">
            <h5 className="fw-bold" style={{ color: "#FFD700" }}>
              2. How We Use Your Data
            </h5>
            <ul className="mt-2">
              <li>Provide and manage your membership.</li>
              <li>Handle referrals and promotions.</li>
              <li>Process payments and renewals securely.</li>
              <li>Improve user experience and send updates.</li>
              <li>Comply with legal obligations.</li>
            </ul>
          </div>

          {/* Section 3 */}
          <div className="mt-4">
            <h5 className="fw-bold" style={{ color: "#FFD700" }}>
              3. Data Sharing
            </h5>
            <p>We never sell or rent user data. We may share data only with:</p>
            <ul>
              <li>Payment processors (İyzico, Stripe)</li>
              <li>Email automation providers</li>
              <li>Verified internal contractors (under NDA)</li>
            </ul>
          </div>

          {/* Section 4 */}
          <div className="mt-4">
            <h5 className="fw-bold" style={{ color: "#FFD700" }}>
              4. Auto-Renewal & Consent
            </h5>
            <p>
              Subscriptions renew automatically unless canceled. We never store
              card credentials directly.
            </p>
          </div>

          {/* Section 5 */}
          <div className="mt-4">
            <h5 className="fw-bold" style={{ color: "#FFD700" }}>
              5. Data Retention
            </h5>
            <p>
              Data is retained only as necessary. To request deletion, email us
              at{" "}
              <a
                href="mailto:support@smartlifeacademy.io"
                style={{
                  color: "#FFF176",
                  textDecoration: "none",
                  transition: "color 0.3s",
                }}
                onMouseEnter={(e) => (e.target.style.color = "#FFD700")}
                onMouseLeave={(e) => (e.target.style.color = "#FFF176")}
              >
                support@smartlifeacademy.io
              </a>
              .
            </p>
          </div>

          {/* Section 6 */}
          <div className="mt-4">
            <h5 className="fw-bold" style={{ color: "#FFD700" }}>
              6. User Rights
            </h5>
            <ul>
              <li>Access, correct, or delete your data.</li>
              <li>Withdraw consent or cancel subscription.</li>
            </ul>
          </div>

          {/* Section 7 */}
          <div className="mt-4">
            <h5 className="fw-bold" style={{ color: "#FFD700" }}>
              7. Security
            </h5>
            <p>
              All data is protected via SSL (HTTPS) and encrypted databases.
              Payments are processed securely through İyzico.
            </p>
          </div>

          {/* Section 8 */}
          <div className="mt-4">
            <h5 className="fw-bold" style={{ color: "#FFD700" }}>
              8. Updates
            </h5>
            <p>
              We may update this policy from time to time. The latest version
              will always be available on our website.
            </p>
          </div>

          <p className="mt-4">
            📧{" "}
            <a
              href="mailto:support@smartlifeacademy.io"
              style={{
                color: "#FFF176",
                textDecoration: "none",
                transition: "color 0.3s",
              }}
              onMouseEnter={(e) => (e.target.style.color = "#FFD700")}
              onMouseLeave={(e) => (e.target.style.color = "#FFF176")}
            >
              support@smartlifeacademy.io
            </a>{" "}
            |{" "}
            <a
              href="https://smartlifeacademy.io"
              style={{
                color: "#FFF176",
                textDecoration: "none",
                transition: "color 0.3s",
              }}
              onMouseEnter={(e) => (e.target.style.color = "#FFD700")}
              onMouseLeave={(e) => (e.target.style.color = "#FFF176")}
            >
              smartlifeacademy.io
            </a>
          </p>
        </div>
      </div>

      {/* Divider */}
      <div className="container text-center my-5">
        <hr className="border-secondary opacity-50" />
      </div>

      {/* Turkish Version */}
      <div className="container mb-5">
        <div
          className="bg-black rounded-4 p-4 p-md-5 shadow-lg"
          style={{
            boxShadow: "0 0 25px rgba(255, 215, 0, 0.25)",
            border: "1px solid rgba(255, 215, 0, 0.25)",
          }}
        >
          <h2 className="fw-bold mb-3" style={{ color: "#FFD700" }}>
            Gizlilik Sözleşmesi – Smart Life Academy
          </h2>
          <p>
            Smart Life Academy (“biz”, “kurum”) kullanıcı gizliliğini korumayı
            taahhüt eder. Bu sözleşme, kişisel verilerinizi nasıl topladığımızı
            ve kullandığımızı açıklar.
          </p>

          {/* Turkish sections styled similarly */}
          <h5 className="fw-bold mt-4" style={{ color: "#FFD700" }}>
            1. Toplanan Bilgiler
          </h5>
          <ul>
            <li>Hesap Bilgileri: Ad, e-posta, şifre.</li>
            <li>Ödeme Bilgileri: İyzico veya Stripe üzerinden güvenli ödeme.</li>
            <li>Referans Verileri: Promosyon kodları, komisyon geçmişi.</li>
            <li>Kullanım Verileri: İlerleme, test sonuçları, etkileşim.</li>
            <li>İletişim Verileri: Destek mesajları.</li>
          </ul>

          <h5 className="fw-bold mt-4" style={{ color: "#FFD700" }}>
            2. Verilerin Kullanım Amacı
          </h5>
          <ul>
            <li>Üyelik ve hizmet erişimi sağlamak.</li>
            <li>Yönlendirme ve komisyon işlemleri.</li>
            <li>Güvenli ödeme ve otomatik yenileme.</li>
            <li>Motivasyon mesajları ve özetler.</li>
            <li>Yasal yükümlülüklerin yerine getirilmesi.</li>
          </ul>

          <h5 className="fw-bold mt-4" style={{ color: "#FFD700" }}>
            3. Veri Paylaşımı
          </h5>
          <p>
            Smart Life Academy kullanıcı verilerini satmaz. Sınırlı paylaşım şu
            taraflarla yapılabilir:
          </p>
          <ul>
            <li>İyzico, Stripe</li>
            <li>E-posta hizmet sağlayıcıları</li>
            <li>Yetkili sistem geliştiricileri</li>
          </ul>

          <h5 className="fw-bold mt-4" style={{ color: "#FFD700" }}>
            4. Otomatik Yenileme ve Onay
          </h5>
          <p>
            Abonelikler iptal edilene kadar otomatik yenilenir. Kart bilgileri
            Smart Life Academy tarafından saklanmaz.
          </p>

          <h5 className="fw-bold mt-4" style={{ color: "#FFD700" }}>
            5. Veri Saklama Süresi
          </h5>
          <p>
            Veriler yalnızca hizmet süresince saklanır. Silme talebi için:{" "}
            <a
              href="mailto:support@smartlifeacademy.io"
              style={{
                color: "#FFF176",
                textDecoration: "none",
                transition: "color 0.3s",
              }}
              onMouseEnter={(e) => (e.target.style.color = "#FFD700")}
              onMouseLeave={(e) => (e.target.style.color = "#FFF176")}
            >
              support@smartlifeacademy.io
            </a>
            .
          </p>

          <h5 className="fw-bold mt-4" style={{ color: "#FFD700" }}>
            6. Kullanıcı Hakları
          </h5>
          <ul>
            <li>Verilere erişim, düzeltme veya silme talebi.</li>
            <li>Onay geri çekme veya abonelik iptali.</li>
          </ul>

          <h5 className="fw-bold mt-4" style={{ color: "#FFD700" }}>
            7. Güvenlik
          </h5>
          <p>
            Tüm işlemler SSL (HTTPS) koruması altındadır. Ödemeler tamamen
            şifrelenmiş biçimde gerçekleştirilir.
          </p>

          <h5 className="fw-bold mt-4" style={{ color: "#FFD700" }}>
            8. Güncellemeler
          </h5>
          <p>
            Bu politika zaman zaman güncellenebilir. En güncel versiyon web
            sitemizde yer alır.
          </p>

          <p className="mt-4">
            📧{" "}
            <a
              href="mailto:support@smartlifeacademy.io"
              style={{
                color: "#FFF176",
                textDecoration: "none",
                transition: "color 0.3s",
              }}
              onMouseEnter={(e) => (e.target.style.color = "#FFD700")}
              onMouseLeave={(e) => (e.target.style.color = "#FFF176")}
            >
              support@smartlifeacademy.io
            </a>{" "}
            |{" "}
            <a
              href="https://smartlifeacademy.io"
              style={{
                color: "#FFF176",
                textDecoration: "none",
                transition: "color 0.3s",
              }}
              onMouseEnter={(e) => (e.target.style.color = "#FFD700")}
              onMouseLeave={(e) => (e.target.style.color = "#FFF176")}
            >
              smartlifeacademy.io
            </a>
          </p>
        </div>
      </div>
    </div>
  );
};

export default PrivacyPolicyPage;
