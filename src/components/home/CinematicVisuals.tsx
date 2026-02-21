
import { motion } from "framer-motion";

const CinematicVisuals = () => {
  return (
    <section className="relative h-[60vh] lg:h-[80vh] overflow-hidden flex items-center justify-center bg-black">
      {/* Background Images with Ken Burns Effect */}
      <div className="absolute inset-0 flex flex-col lg:flex-row">
        <div className="relative w-full lg:w-1/2 h-1/2 lg:h-full overflow-hidden border-b lg:border-b-0 lg:border-r border-white/10">
          <motion.img
            src="/cinematic-1.jpg"
            alt="Cinematic Visual 1"
            className="w-full h-full object-cover opacity-80"
            style={{ objectPosition: "center 15%" }}
            initial={{ scale: 1.1 }}
            animate={{ 
              scale: 1,
              transition: { duration: 20, repeat: Infinity, repeatType: "reverse", ease: "linear" }
            }}
          />
          <div className="absolute inset-0 bg-gradient-to-b lg:bg-gradient-to-r from-black/40 to-transparent" />
        </div>

        <div className="relative w-full lg:w-1/2 h-1/2 lg:h-full overflow-hidden">
          <motion.img
            src="/cinematic-2.jpg"
            alt="Cinematic Visual 2"
            className="w-full h-full object-cover opacity-80"
            initial={{ scale: 1, y: "-5%" }}
            animate={{ 
              scale: 1.2, 
              y: "0%",
              transition: { duration: 25, repeat: Infinity, repeatType: "reverse", ease: "linear" }
            }}
          />
          <div className="absolute inset-0 bg-gradient-to-t lg:bg-gradient-to-l from-black/40 to-transparent" />
        </div>
      </div>


      {/* Overlay Content */}
      <div className="relative z-10 text-center px-4 max-w-4xl">
        <motion.div
          initial={{ opacity: 0, y: 30 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.8 }}
          className="space-y-6"
        >
          <span className="text-white/70 uppercase tracking-[0.3em] text-sm font-medium">La Experiencia</span>
          <h2 className="text-4xl md:text-6xl lg:text-7xl font-heading font-bold text-white leading-tight">
            Sentite <span className="text-primary italic">Única</span><br />
            en cada detalle
          </h2>
          <div className="w-24 h-px bg-primary mx-auto my-8 opacity-60" />
          <p className="text-white/60 text-lg md:text-xl font-light max-w-2xl mx-auto italic">
            "Donde la sofisticación se encuentra con tu estilo personal."
          </p>
        </motion.div>
      </div>
    </section>
  );
};

export default CinematicVisuals;
