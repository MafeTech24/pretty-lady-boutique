import { motion } from "framer-motion";
import Header from "@/components/layout/Header";
import Footer from "@/components/layout/Footer";
import { Accordion, AccordionContent, AccordionItem, AccordionTrigger } from "@/components/ui/accordion";
import { HelpCircle, Truck, RefreshCw, Mail, Phone } from "lucide-react";

const FAQPage = () => {

  const sections = [
    {
      id: "faq",
      title: "Preguntas Frecuentes",
      icon: HelpCircle,
      items: [
        {
          q: "¿Cómo realizo una compra?",
          a: "Es muy simple. Navegá por nuestras categorías, seleccioná el producto que te guste, elegí talle y color, y agregalo al carrito. Luego, hacé clic en el ícono del carrito y seguí los pasos para completar tus datos y el pago."
        },
        {
          q: "¿Es seguro comprar en Pretty Lady?",
          a: "Totalmente. Protegemos tus datos con los más altos estándares de seguridad. Los pagos se procesan a través de plataformas líderes como Mercado Pago para garantizar tu tranquilidad."
        },
        {
          q: "¿Necesito crear una cuenta para comprar?",
          a: "No es obligatorio, podés comprar como invitado. Sin embargo, te recomendamos crear una cuenta para seguir tus pedidos y guardar tus datos para futuras compras."
        }
      ]
    },
    {
      id: "envios",
      title: "Envíos y Entregas",
      icon: Truck,
      items: [
        {
          q: "¿Cuáles son los métodos de envío?",
          a: "Realizamos envíos a todo el país a través de Correo Argentino y Andreani. En CABA y GBA contamos con envío rápido (Express) que llega en 24-48hs hábiles."
        },
        {
          q: "¿Cuánto demora en llegar mi pedido?",
          a: "Los envíos estándar demoran entre 3 y 7 días hábiles dependiendo de la zona. Los envíos Express demoran de 1 a 2 días hábiles."
        },
        {
          q: "¿Puedo retirar mi pedido en persona?",
          a: "Sí, contamos con un punto de retiro gratuito en nuestro showroom en Palermo, Buenos Aires. Podrás elegir esta opción durante el checkout."
        }
      ]
    },
    {
      id: "cambios",
      title: "Cambios y Devoluciones",
      icon: RefreshCw,
      items: [
        {
          q: "¿Cómo realizo un cambio?",
          a: "Tenés 30 días para realizar cambios. Las prendas deben estar en perfecto estado y con su etiqueta original. Podés realizarlo en nuestro showroom o por correo (el costo del primer cambio por talle es asumido por nosotros)."
        },
        {
          q: "¿Qué hago si mi pedido llegó con una falla?",
          a: "Por favor, contactanos inmediatamente vía WhatsApp o email con una foto de la prenda. Nos encargaremos de enviarte una nueva sin costo de envío."
        }
      ]
    }
  ];

  return (
    <div className="min-h-screen flex flex-col bg-background">
      <Header />
      <main className="flex-1">
        <section className="py-16 lg:py-24 bg-secondary/30">
          <div className="container mx-auto px-4 text-center">
            <motion.h1 
              className="font-heading text-4xl lg:text-5xl font-bold text-foreground mb-4"
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
            >
              Centro de Ayuda
            </motion.h1>
            <p className="text-muted-foreground max-w-2xl mx-auto">
              Todo lo que necesitás saber sobre tus compras, envíos y nuestra política de cambios.
            </p>
          </div>
        </section>

        <section className="py-12 lg:py-20">
          <div className="container mx-auto px-4 max-w-4xl">
            <div className="space-y-16">
              {sections.map((section, idx) => (
                <motion.div 
                  key={section.id}
                  initial={{ opacity: 0, y: 30 }}
                  whileInView={{ opacity: 1, y: 0 }}
                  viewport={{ once: true }}
                  transition={{ delay: idx * 0.1 }}
                >
                  <div className="flex items-center gap-3 mb-6 border-b pb-4 border-primary/20">
                    <section.icon className="h-6 w-6 text-primary" />
                    <h2 className="font-heading text-2xl font-semibold text-foreground" id={section.id}>
                      {section.title}
                    </h2>
                  </div>
                  
                  <Accordion type="single" collapsible className="w-full">
                    {section.items.map((item, i) => (
                      <AccordionItem key={i} value={`${section.id}-${i}`}>
                        <AccordionTrigger className="text-left font-medium hover:text-primary transition-colors">
                          {item.q}
                        </AccordionTrigger>
                        <AccordionContent className="text-muted-foreground leading-relaxed">
                          {item.a}
                        </AccordionContent>
                      </AccordionItem>
                    ))}
                  </Accordion>
                </motion.div>
              ))}
            </div>

            {/* Support section */}
            <motion.div 
              className="mt-20 p-8 rounded-3xl bg-primary/5 text-center border border-primary/10"
              initial={{ opacity: 0, scale: 0.95 }}
              whileInView={{ opacity: 1, scale: 1 }}
              viewport={{ once: true }}
            >
              <h3 className="font-heading text-xl font-bold mb-4">¿No encontraste lo que buscabas?</h3>
              <p className="text-muted-foreground mb-6">
                Nuestro equipo de atención al cliente está disponible para ayudarte.
              </p>
              <div className="flex flex-col sm:flex-row gap-4 justify-center">
                <div className="flex items-center justify-center gap-2 p-3 bg-background rounded-xl shadow-sm border">
                  <Mail className="h-4 w-4 text-primary" />
                  <span className="text-sm font-medium">hola@prettylady.com</span>
                </div>
                <div className="flex items-center justify-center gap-2 p-3 bg-background rounded-xl shadow-sm border">
                  <Phone className="h-4 w-4 text-primary" />
                  <span className="text-sm font-medium">+54 11 1234-5678</span>
                </div>
              </div>
            </motion.div>
          </div>
        </section>
      </main>
      <Footer />
    </div>
  );
};

export default FAQPage;

