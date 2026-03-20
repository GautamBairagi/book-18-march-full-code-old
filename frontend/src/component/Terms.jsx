

// import React, { useState, useEffect } from 'react';
// import Header from './Header';

// export default function TermsPage() {
//   const [lang, setLang] = useState('en'); // 'en' or 'tr'

//   useEffect(() => {
//     const styleId = 'terms-page-styles';
//     if (document.getElementById(styleId)) return;

//   const css = `
//     body { background-color: #000 !important; color: #fff !important; font-family: 'Poppins', sans-serif; }
//     .sla-terms-wrapper { min-height: 100vh; padding: 3rem 0; color: #fff; }
//     .sla-card { background: rgba(255,255,255,0.03); border: 1px solid rgba(255,215,0,0.12); box-shadow: 0 0 15px rgba(255,215,0,0.08); }

//     /* ✨ Metallic Gold Headings */
//     .sla-heading, .sla-subheading {
//       background: linear-gradient(90deg, #FFD700, #FFF3B0, #FFD700);
//       -webkit-background-clip: text;
//       -webkit-text-fill-color: transparent;
//       font-weight: 600;
//     }

//     .sla-cta {
//       background: linear-gradient(90deg,#ffd700,#ffdf80);
//       color: #000;
//       font-weight: 600;
//       border: none;
//       box-shadow: 0 0 10px rgba(255,215,0,0.5);
//     }

//     .sla-scroll { 
//       max-height: 64vh; 
//       overflow:auto; 
//       padding: 1.25rem; 
//       color: #ffffff; 
//       font-size: 1.05rem;
//       line-height: 1.7;
//     }

//     .sla-small { color: #ffffff; }
//     .sla-section { margin-bottom: 1.25rem; color: #ffffff; }
//     a.sla-link { color: #ffd700; text-decoration: underline; }

//     p, li, ul, ol {
//       color: #ffffff !important;
//       opacity: 1 !important;
//     }

//     /* Sidebar Navigation */
//     .nav-link.text-white-50 {
//       color: #ffffff !important;
//       opacity: 0.9 !important;
//       transition: all 0.2s ease;
//     }
//     .nav-link.text-white-50:hover {
//       color: #ffd700 !important;
//       transform: translateX(2px);
//     }

//     @media (max-width: 575px) {
//       .sla-scroll { max-height: 50vh; }
//     }
//   `;

//   const styleEl = document.createElement('style');
//   styleEl.id = styleId;
//   styleEl.appendChild(document.createTextNode(css));
//   document.head.appendChild(styleEl);
// }, []);


//   const handlePrint = () => window.print();

//   return (
//     <div className="sla-terms-wrapper">
//       <div className="container">
//         <div className="row justify-content-center">
//           <div className="col-12 col-lg-10">
//              <Header></Header>
//             <div className="d-flex align-items-center justify-content-between mb-3">
//               <div>
//                 <h1 className="sla-heading mb-0">Smart Life Academy</h1>
//                 <div className="sla-small">Terms &amp; Conditions</div>
//                 <div className="text-muted small">Last Updated: October 11, 2025</div>
//               </div>

//               <div className="d-flex gap-2">
//                 <div className="btn-group" role="group" aria-label="language toggle">
//                   <button
//                     type="button"
//                     className={`btn btn-sm ${lang === 'en' ? 'btn-warning' : 'btn-outline-light'}`}
//                     onClick={() => setLang('en')}
//                   >English</button>
//                   <button
//                     type="button"
//                     className={`btn btn-sm ${lang === 'tr' ? 'btn-warning' : 'btn-outline-light'}`}
//                     onClick={() => setLang('tr')}
//                   >Türkçe</button>
//                 </div>

//                 <button className="btn btn-sm sla-cta" onClick={handlePrint} title="Print/Save as PDF">Print / Save PDF</button>
//               </div>
//             </div>

//             <div className="card sla-card">
//               <div className="card-body">
//                 <div className="row">
//                   <div className="col-12 col-md-3 border-end d-none d-md-block">
//                     <nav className="nav flex-column small">
//                       <button className="nav-link text-start text-white-50" onClick={() => document.getElementById('overview')?.scrollIntoView({behavior:'smooth'})}>1. Overview</button>
//                       <button className="nav-link text-start text-white-50" onClick={() => document.getElementById('membership')?.scrollIntoView({behavior:'smooth'})}>2. Membership</button>
//                       <button className="nav-link text-start text-white-50" onClick={() => document.getElementById('payments')?.scrollIntoView({behavior:'smooth'})}>3. Payments</button>
//                       <button className="nav-link text-start text-white-50" onClick={() => document.getElementById('refund')?.scrollIntoView({behavior:'smooth'})}>4. Refunds</button>
//                       <button className="nav-link text-start text-white-50" onClick={() => document.getElementById('referral')?.scrollIntoView({behavior:'smooth'})}>5. Referral</button>
//                       <button className="nav-link text-start text-white-50" onClick={() => document.getElementById('responsibilities')?.scrollIntoView({behavior:'smooth'})}>6. Responsibilities</button>
//                       <button className="nav-link text-start text-white-50" onClick={() => document.getElementById('ip')?.scrollIntoView({behavior:'smooth'})}>7. IP</button>
//                       <button className="nav-link text-start text-white-50" onClick={() => document.getElementById('liability')?.scrollIntoView({behavior:'smooth'})}>8. Liability</button>
//                       <button className="nav-link text-start text-white-50" onClick={() => document.getElementById('mod')?.scrollIntoView({behavior:'smooth'})}>9. Modifications</button>
//                       <button className="nav-link text-start text-white-50" onClick={() => document.getElementById('law')?.scrollIntoView({behavior:'smooth'})}>10. Governing Law</button>
//                     </nav>
//                   </div>

//                   <div className="col-12 col-md-9">
//                     <div className="sla-scroll">

//                       {lang === 'en' ? (
//                         <div>
//                           <section id="overview" className="sla-section">
//                             <h4 className="sla-heading">Terms &amp; Conditions – Smart Life Academy</h4>
//                             <p className="sla-small">Last Updated: October 11, 2025</p>
//                             <p>Welcome to Smart Life Academy. By accessing or using <a className="sla-link" href="https://smartlifeacademy.io">https://smartlifeacademy.io</a> ("Website"), you agree to be bound by the following Terms and Conditions ("Agreement"). Please read them carefully before subscribing or accessing our digital content.</p>
//                           </section>

//                           <section id="membership" className="sla-section">
//                             <h5 className="sla-subheading">1. General Overview</h5>
//                             <p>Smart Life Academy provides digital educational content, daily book summaries, audio lessons, and an AI-powered life coach system ("SmartCoachAI"). The platform is operated by Smart Life Academy and offers membership plans of 1 month, 6 months, or 1 year, with features described on the website.</p>

//                             <h5 className="sla-subheading mt-3">2. Membership and Access</h5>
//                             <ul>
//                               <li>Users must create an account using a valid email address.</li>
//                               <li>Each membership allows one active device login at a time.</li>
//                               <li>Access begins immediately after payment and remains active for the purchased period unless canceled.</li>
//                               <li>Users agree to provide accurate information during registration and to keep login details confidential.</li>
//                             </ul>
//                           </section>

//                           <section id="payments" className="sla-section">
//                             <h5 className="sla-subheading">3. Payments and Renewals</h5>
//                             <ul>
//                               <li>All payments are processed securely through İyzico or other approved payment partners.</li>
//                               <li>Memberships renew automatically at the end of each billing period (1-month, 6-month, 1-year) unless canceled by the user.</li>
//                               <li>Members who do not complete the 30-Day 30-Book Challenge automatically continue their 1-month membership until canceled.</li>
//                               <li>Prices are displayed in Turkish Lira (TL) and include VAT.</li>
//                             </ul>
//                           </section>

//                           <section id="refund" className="sla-section">
//                             <h5 className="sla-subheading">4. No Refund Policy</h5>
//                             <p>Because services are delivered digitally and instantly, and include referral commission features, no refunds (partial or full) are provided once payment is processed. Users may cancel their subscription anytime; cancellations take effect for the next billing period.</p>
//                           </section>

//                           <section id="referral" className="sla-section">
//                             <h5 className="sla-subheading">5. Referral and Promotion Program</h5>
//                             <ul>
//                               <li>Each active member receives a unique promo code.</li>
//                               <li>Members earn 20% commission whenever their code is used to purchase a plan.</li>
//                               <li>New buyers receive 20% discount on every renewal made using a valid promo code.</li>
//                               <li>Commissions are paid monthly for verified purchases only while the referrer’s membership remains active.</li>
//                               <li>Users who cancel their membership lose future commission eligibility, even if new purchases occur through their old promo code.</li>
//                             </ul>
//                           </section>

//                           <section id="responsibilities" className="sla-section">
//                             <h5 className="sla-subheading">6. User Responsibilities</h5>
//                             <ul>
//                               <li>Members agree to use the platform for personal learning only.</li>
//                               <li>Sharing login information, downloading or redistributing content, or using Smart Life Academy materials for commercial purposes is strictly prohibited.</li>
//                               <li>Users must not engage in fraud, false referrals, or any misuse of promo codes.</li>
//                               <li>The platform reserves the right to suspend or terminate accounts violating these terms.</li>
//                             </ul>
//                           </section>

//                           <section id="ip" className="sla-section">
//                             <h5 className="sla-subheading">7. Intellectual Property</h5>
//                             <p>All book summaries, audio files, chatbot prompts, software code, and brand assets belong to Smart Life Academy. Unauthorized copying, distribution, or AI model scraping of our content is prohibited.</p>
//                           </section>

//                           <section id="liability" className="sla-section">
//                             <h5 className="sla-subheading">8. Limitation of Liability</h5>
//                             <p>Smart Life Academy is not responsible for indirect, incidental, or consequential damages arising from the use or inability to use the service. The user is responsible for ensuring device compatibility and stable internet access.</p>
//                           </section>

//                           <section id="mod" className="sla-section">
//                             <h5 className="sla-subheading">9. Modification of Terms</h5>
//                             <p>Smart Life Academy reserves the right to update or modify these Terms &amp; Conditions at any time. Changes take effect immediately upon publication on the website.</p>
//                           </section>

//                           <section id="law" className="sla-section">
//                             <h5 className="sla-subheading">10. Governing Law</h5>
//                             <p>This Agreement is governed by the laws of the Republic of Turkey. In case of disputes, the Consumer Arbitration Committees or Consumer Courts of the user’s residence will have jurisdiction.</p>

//                             <h6 className="mt-3 sla-heading">Contact Information</h6>
//                             <p className="sla-small">📧 <a className="sla-link" href="mailto:support@smartlifeacademy.io">support@smartlifeacademy.io</a><br/>🌐 <a className="sla-link" href="https://smartlifeacademy.io">https://smartlifeacademy.io</a></p>

//                             <p className="sla-small mt-3">Smart Life Academy – Empowering smarter, happier, and more meaningful lives.</p>
//                           </section>
//                         </div>
//                       ) : (
//                         <div>
//                           <section id="overview_tr" className="sla-section">
//                             <h4 className="sla-heading">Kullanım Şartları – Smart Life Academy</h4>
//                             <p className="sla-small">Son Güncelleme: 11 Ekim 2025</p>
//                             <p>https://smartlifeacademy.io ("Web Sitesi") adresine erişen veya bu platformu kullanan her kullanıcı, aşağıdaki şartları kabul etmiş sayılır. Lütfen üyelik oluşturmadan veya ödeme yapmadan önce bu şartları dikkatle okuyunuz.</p>
//                           </section>

//                           <section id="membership_tr" className="sla-section">
//                             <h5 className="sla-subheading">1. Genel Bilgiler</h5>
//                             <p>Smart Life Academy; kişisel gelişim kitap özetleri, sesli yayınlar ve yapay zekâ destekli yaşam koçu (SmartCoachAI) hizmeti sunan dijital bir platformdur. Üyelik süreleri 1 ay, 6 ay veya 1 yıl olarak sunulur.</p>

//                             <h5 className="sla-subheading mt-3">2. Üyelik ve Erişim</h5>
//                             <ul>
//                               <li>Kullanıcılar geçerli bir e-posta adresiyle hesap oluşturmalıdır.</li>
//                               <li>Her üyelik aynı anda sadece bir cihazdan giriş yapılmasına izin verir.</li>
//                               <li>Ödeme tamamlandığında erişim anında başlar ve iptal edilmedikçe üyelik süresi boyunca devam eder.</li>
//                               <li>Kullanıcı bilgileri doğru ve güncel tutulmalıdır.</li>
//                             </ul>
//                           </section>

//                           <section id="payments_tr" className="sla-section">
//                             <h5 className="sla-subheading">3. Ödemeler ve Yenilemeler</h5>
//                             <ul>
//                               <li>Tüm ödemeler İyzico veya onaylı ödeme altyapıları aracılığıyla güvenli biçimde yapılır.</li>
//                               <li>Üyelikler, kullanıcı iptal etmediği sürece dönem sonunda otomatik olarak yenilenir.</li>
//                               <li>30 Gün 30 Kitap Mücadelesini tamamlamayan kullanıcıların 1 aylık üyelikleri otomatik olarak devam eder.</li>
//                               <li>Fiyatlar Türk Lirası (TL) cinsindendir ve KDV dâhildir.</li>
//                             </ul>
//                           </section>

//                           <section id="refund_tr" className="sla-section">
//                             <h5 className="sla-subheading">4. İade Politikası</h5>
//                             <p>Hizmetin dijital ve anında teslim edilmesi, ayrıca referans komisyon sistemi nedeniyle iade yapılmamaktadır. Kullanıcılar istedikleri zaman iptal edebilir; iptal mevcut dönemi değil, bir sonraki yenileme dönemini etkiler.</p>
//                           </section>

//                           <section id="referral_tr" className="sla-section">
//                             <h5 className="sla-subheading">5. Referans ve Promosyon Programı</h5>
//                             <ul>
//                               <li>Her aktif üyeye özel bir promosyon kodu verilir.</li>
//                               <li>Kod aracılığıyla yapılan her satın alma işleminde üye %20 komisyon kazanır.</li>
//                               <li>Yeni alıcılar, geçerli kodla yapılan her yenilemede %20 indirim kazanır.</li>
//                               <li>Komisyon ödemeleri yalnızca doğrulanmış satışlar için yapılır ve yönlendiren üyenin üyeliği aktif olduğu sürece devam eder.</li>
//                               <li>Üyelik iptal edilirse, yeni alımlardan komisyon kazanılamaz.</li>
//                             </ul>
//                           </section>

//                           <section id="responsibilities_tr" className="sla-section">
//                             <h5 className="sla-subheading">6. Kullanıcı Yükümlülükleri</h5>
//                             <ul>
//                               <li>Platform yalnızca kişisel gelişim ve eğitim amaçlı kullanılabilir.</li>
//                               <li>Giriş bilgilerinin paylaşılması, içeriklerin kopyalanması veya ticari amaçla kullanılması yasaktır.</li>
//                               <li>Sahte referanslar veya kötüye kullanım durumlarında hesap askıya alınabilir.</li>
//                             </ul>
//                           </section>

//                           <section id="ip_tr" className="sla-section">
//                             <h5 className="sla-subheading">7. Fikri Mülkiyet Hakları</h5>
//                             <p>Tüm kitap özetleri, ses dosyaları, chatbot içerikleri, yazılım kodları ve marka unsurları Smart Life Academy’ye aittir. Bu içeriklerin izinsiz paylaşımı veya çoğaltılması yasaktır.</p>
//                           </section>

//                           <section id="liability_tr" className="sla-section">
//                             <h5 className="sla-subheading">8. Sorumluluğun Sınırlandırılması</h5>
//                             <p>Smart Life Academy, hizmetin dijital ve anında teslim edilmesi nedeniyle dolaylı zararlardan sorumlu değildir. Cihaz uyumluluğu ve internet bağlantısı kullanıcının sorumluluğundadır.</p>
//                           </section>

//                           <section id="mod_tr" className="sla-section">
//                             <h5 className="sla-subheading">9. Şartların Güncellenmesi</h5>
//                             <p>Smart Life Academy bu şartları dilediği zaman güncelleyebilir. Güncel sürüm web sitesinde yayımlandığı anda geçerlilik kazanır.</p>
//                           </section>

//                           <section id="law_tr" className="sla-section">
//                             <h5 className="sla-subheading">10. Uygulanacak Hukuk</h5>
//                             <p>Bu sözleşme Türkiye Cumhuriyeti yasalarına tabidir. Uyuşmazlık durumunda, Tüketici Hakem Heyetleri veya Tüketici Mahkemeleri yetkilidir.</p>

//                             <h6 className="mt-3 sla-heading">İletişim</h6>
//                             <p className="sla-small">📧 <a className="sla-link" href="mailto:support@smartlifeacademy.io">support@smartlifeacademy.io</a><br/>🌐 <a className="sla-link" href="https://smartlifeacademy.io">https://smartlifeacademy.io</a></p>

//                             <p className="sla-small mt-3">Smart Life Academy – Bilgiyle dönüş, yaşamını güçlendir.</p>
//                           </section>
//                         </div>
//                       )}

//                     </div>
//                   </div>
//                 </div>

//               </div>
//             </div>

//             <div className="text-center text-muted small mt-3">© {new Date().getFullYear()} Smart Life Academy</div>

//           </div>
//         </div>
//       </div>
//     </div>
//   );
// }


import React, { useState, useEffect } from 'react';
import Header from './Header';

export default function TermsPage() {
  const [lang, setLang] = useState('en'); // 'en' or 'tr'

  useEffect(() => {
    const styleId = 'terms-page-styles';
    if (document.getElementById(styleId)) return;

    const css = `
      body { background-color: #000 !important; color: #fff !important; font-family: 'Poppins', sans-serif; }
      .sla-terms-wrapper { min-height: 100vh; padding: 3rem 0; color: #fff; }
      .sla-card { background: rgba(255,255,255,0.03); border: 1px solid rgba(255,215,0,0.12); box-shadow: 0 0 15px rgba(255,215,0,0.08); }

      .sla-heading, .sla-subheading {
        background: linear-gradient(90deg, #FFD700, #FFF3B0, #FFD700);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        font-weight: 600;
      }

      .sla-cta {
        background: linear-gradient(90deg,#ffd700,#ffdf80);
        color: #000;
        font-weight: 600;
        border: none;
        box-shadow: 0 0 10px rgba(255,215,0,0.5);
      }

      .sla-scroll { max-height: 64vh; overflow:auto; padding: 1.25rem; color: #ffffff; font-size: 1.05rem; line-height: 1.7; }
      .sla-small { color: #ffffff; }
      .sla-section { margin-bottom: 1.25rem; color: #ffffff; }
      a.sla-link { color: #ffd700; text-decoration: underline; }
      p, li, ul, ol { color: #ffffff !important; opacity: 1 !important; }

      .nav-link.text-white-50 {
        color: #ffffff !important; opacity: 0.9 !important; transition: all 0.2s ease;
      }
      .nav-link.text-white-50:hover {
        color: #ffd700 !important; transform: translateX(2px);
      }

      @media (max-width: 575px) { .sla-scroll { max-height: 50vh; } }
    `;
    const styleEl = document.createElement('style');
    styleEl.id = styleId;
    styleEl.appendChild(document.createTextNode(css));
    document.head.appendChild(styleEl);
  }, []);

  const handlePrint = () => window.print();

  // 🈺 Translations
  const t = {
    en: {
      title: "Smart Life Academy",
      subtitle: "Terms & Conditions",
      lastUpdated: "Last Updated: October 11, 2025",
      print: "Print / Save PDF",
      sidebar: [
        "1. Overview",
        "2. Membership",
        "3. Payments",
        "4. Refunds",
        "5. Referral",
        "6. Responsibilities",
        "7. IP",
        "8. Liability",
        "9. Modifications",
        "10. Governing Law"
      ],
    },
    tr: {
      title: "Smart Life Academy",
      subtitle: "Kullanım Şartları",
      lastUpdated: "Son Güncelleme: 11 Ekim 2025",
      print: "Yazdır / PDF Kaydet",
      sidebar: [
        "1. Genel Bilgiler",
        "2. Üyelik",
        "3. Ödemeler",
        "4. İadeler",
        "5. Referans",
        "6. Sorumluluklar",
        "7. Fikri Haklar",
        "8. Sorumluluk",
        "9. Güncellemeler",
        "10. Yasal Hükümler"
      ],
    },
  };

  const text = t[lang];

  return (
    <div className="sla-terms-wrapper">
      <div className="container">
        <div className="row justify-content-center">
          <div className="col-12 col-lg-10">
            <Header />
            <div className="d-flex align-items-center justify-content-between mb-3">
              <div>
                <h1 className="sla-heading mb-0">{text.title}</h1>
                <div className="sla-small">{text.subtitle}</div>
                <div className="text-muted small">{text.lastUpdated}</div>
              </div>

              {/* <div className="d-flex gap-2">
                <div className="btn-group" role="group">
                  <button
                    type="button"
                    className={`btn btn-sm ${lang === 'en' ? 'btn-warning' : 'btn-outline-light'}`}
                    onClick={() => setLang('en')}
                  >
                    English
                  </button>
                  <button
                    type="button"
                    className={`btn btn-sm ${lang === 'tr' ? 'btn-warning' : 'btn-outline-light'}`}
                    onClick={() => setLang('tr')}
                  >
                    Türkçe
                  </button>
                </div>

                <button className="btn btn-sm sla-cta" onClick={handlePrint}>
                  {text.print}
                </button>
              </div> */}
            </div>

            <div className="card sla-card">
              <div className="card-body">
                <div className="row">
                  {/* Sidebar */}
                  <div className="col-12 col-md-3 border-end d-none d-md-block">
                    <nav className="nav flex-column small">
                      {text.sidebar.map((item, i) => (
                        <button
                          key={i}
                          className="nav-link text-start text-white-50"
                          onClick={() => document.getElementById(`section-${i+1}`)?.scrollIntoView({ behavior: 'smooth' })}
                        >
                          {item}
                        </button>
                      ))}
                    </nav>
                  </div>

                  {/* Main Content */}
                  <div className="col-12 col-md-9">
                    <div className="sla-scroll">
                      {lang === 'en' ? (
                        <>
                          <h4 className="sla-heading" id="section-1">Terms & Conditions – Smart Life Academy</h4>
                          <p>Welcome to Smart Life Academy. By accessing or using <a className="sla-link" href="https://smartlifeacademy.io">https://smartlifeacademy.io</a>, you agree to our Terms.</p>
                          <h5 className="sla-subheading" id="section-2">1. General Overview</h5>
                          <p>Smart Life Academy provides digital educational content, audio lessons, and AI-powered coaching.</p>
                          <h5 className="sla-subheading" id="section-3">2. Membership</h5>
                          <p>Users must create an account with a valid email. Access starts after payment.</p>
                          <h5 className="sla-subheading" id="section-4">3. Payments</h5>
                          <p>Payments are processed securely via İyzico.</p>
                          <h5 className="sla-subheading" id="section-5">4. Refunds</h5>
                          <p>No refunds for digital content once delivered.</p>
                          <h5 className="sla-subheading" id="section-6">5. Referral</h5>
                          <p>Members earn 20% commission through referrals.</p>
                          <h5 className="sla-subheading" id="section-7">6. Responsibilities</h5>
                          <p>Users must not share accounts or misuse materials.</p>
                          <h5 className="sla-subheading" id="section-8">7. IP</h5>
                          <p>All content belongs to Smart Life Academy.</p>
                          <h5 className="sla-subheading" id="section-9">8. Liability</h5>
                          <p>We are not liable for indirect damages.</p>
                          <h5 className="sla-subheading" id="section-10">9. Modifications</h5>
                          <p>We may update terms anytime.</p>
                        </>
                      ) : (
                        <>
                          <h4 className="sla-heading" id="section-1">Kullanım Şartları – Smart Life Academy</h4>
                          <p><a className="sla-link" href="https://smartlifeacademy.io">https://smartlifeacademy.io</a> adresini kullanan herkes bu şartları kabul eder.</p>
                          <h5 className="sla-subheading" id="section-2">1. Genel Bilgiler</h5>
                          <p>Smart Life Academy; dijital içerikler, sesli dersler ve yapay zekâ koçluğu sunar.</p>
                          <h5 className="sla-subheading" id="section-3">2. Üyelik</h5>
                          <p>Kullanıcılar geçerli bir e-posta ile hesap oluşturmalıdır. Ödeme sonrası erişim başlar.</p>
                          <h5 className="sla-subheading" id="section-4">3. Ödemeler</h5>
                          <p>Ödemeler güvenli şekilde İyzico aracılığıyla yapılır.</p>
                          <h5 className="sla-subheading" id="section-5">4. İadeler</h5>
                          <p>Dijital hizmetler için iade yapılmaz.</p>
                          <h5 className="sla-subheading" id="section-6">5. Referans</h5>
                          <p>Üyeler referans kodu ile %20 komisyon kazanır.</p>
                          <h5 className="sla-subheading" id="section-7">6. Sorumluluklar</h5>
                          <p>Hesap paylaşımı veya kötüye kullanım yasaktır.</p>
                          <h5 className="sla-subheading" id="section-8">7. Fikri Haklar</h5>
                          <p>Tüm içerikler Smart Life Academy’ye aittir.</p>
                          <h5 className="sla-subheading" id="section-9">8. Sorumluluk</h5>
                          <p>Dolaylı zararlardan sorumlu tutulamaz.</p>
                          <h5 className="sla-subheading" id="section-10">9. Güncellemeler</h5>
                          <p>Şartlar dilediğimiz zaman güncellenebilir.</p>
                        </>
                      )}
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <div className="text-center text-muted small mt-3">
              © {new Date().getFullYear()} Smart Life Academy
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
