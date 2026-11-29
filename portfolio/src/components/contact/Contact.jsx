import React, { useRef } from "react";
import "./contact.css";

const Contact = () => {
  const form = useRef();

  const sendEmail = (e) => {
    e.preventDefault();
  };

  return (
  <section className="contact section" id="contact">
  <h2 className="section__title">Contact Me</h2>
  <span className="section__subtitle">Thank you for reaching out, I will get back to you as soon as possible.</span>

  <div className="contact__container container grid">
    <div className="contact__content">
      <div className="contact__info">
        <a href="mailto:naingminoo.ryan@gmail.com" className="contact__card">
          <i className="bx bx-mail-send contact__card-icon"></i>
          <h3 className="contact__card-title">Email</h3>
          <span className="contact__card-data">naingminoo.ryan@gmail.com</span>
          <i className="bx bx-right-arrow-alt contact__button-icon"></i>
        </a>

        <a href="https://api.whatsapp.com/send?phone=+6584687792&text=Hello!" className="contact__card">
          <i className="bx bxl-whatsapp contact__card-icon"></i>
          <h3 className="contact__card-title">Whatsapp</h3>
          <span className="contact__card-data">+65 8468 7792</span>
          <i className="bx bx-right-arrow-alt contact__button-icon"></i>
        </a>

        <a href="https://www.linkedin.com/in/naingminoo-ryan" className="contact__card">
          <i className="bx bxl-linkedin contact__card-icon"></i>
          <h3 className="contact__card-title">LinkedIn</h3>
          <span className="contact__card-data">@naingminoo-ryan</span>
          <i className="bx bx-right-arrow-alt contact__button-icon"></i>
        </a>
      </div>
    </div>
  </div>
  </section>

  );
};

export default Contact;
