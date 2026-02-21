
import { useState, useRef, useEffect } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { MessageCircle, X, Send, Sparkles, Loader2 } from "lucide-react";
import { GoogleGenerativeAI } from "@google/generative-ai";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { ScrollArea } from "@/components/ui/scroll-area";
import { supabase } from "@/integrations/supabase/client";

const API_KEY = import.meta.env.VITE_GOOGLE_AI_API_KEY;
const genAI = API_KEY ? new GoogleGenerativeAI(API_KEY) : null;

type Message = {
  role: "user" | "assistant";
  content: string;
};

export function ChatBot() {
  const [isOpen, setIsOpen] = useState(false);
  const [input, setInput] = useState("");
  const [messages, setMessages] = useState<Message[]>([
    { role: "assistant", content: "¡Hola! Soy tu asistente de Pretty Lady. ¿En qué puedo ayudarte hoy?" }
  ]);
  const [isLoading, setIsLoading] = useState(false);
  const [productsContext, setProductsContext] = useState("");
  const messagesEndRef = useRef<HTMLDivElement>(null);

  // Fetch products context once
  useEffect(() => {
    async function fetchContext() {
      try {
        const { data: products } = await supabase
          .from("products")
          .select("name, base_price, description, category:categories(name)")
          .eq("is_active", true);

        if (products) {
          const context = products.map(p => 
            `- ${p.name}: ${p.base_price} ARS. Categoría: ${p.category?.name || 'N/A'}. Descripción: ${p.description || ''}`
          ).join("\n");
          setProductsContext(context);
        }
      } catch (err) {
        console.error("Error fetching products for chatbot:", err);
      }
    }
    fetchContext();
  }, []);

  // Update scroll
  useEffect(() => {
    messagesEndRef.current?.scrollIntoView({ behavior: "smooth" });
  }, [messages, isLoading]);

  const handleSend = async () => {
    if (!input.trim() || isLoading) return;

    const userMessage = input.trim();
    setInput("");
    setMessages(prev => [...prev, { role: "user", content: userMessage }]);
    setIsLoading(true);

    try {
      if (!genAI) {
        throw new Error("Configuración incompleta.");
      }
      
      const model = genAI.getGenerativeModel({ model: "gemini-2.5-flash" });
      
      const prompt = `
        Eres "Pretty Lady Assistant", la asistente virtual y personal shopper de "Pretty Lady", una boutique de moda femenina premium en Buenos Aires, Argentina.
        Tu tono es elegante, amable, servicial y sofisticado. Hablas en español (Argentina) de forma natural (usando "voseo" suave si es apropiado para una boutique de lujo).
        
        CONTEXTO DE LA TIENDA:
        - Ubicación: Buenos Aires, Argentina.
        - Envíos: Nacionales. Estándar, Express y retiro en tienda.
        - Pagos: Mercado Pago, Transferencia y Efectivo.
        
        PRODUCTOS ACTUALES DISPONIBLES EN STOCK:
        ${productsContext || "Nuestras nuevas colecciones están siendo catalogadas."}

        INSTRUCCIONES CRÍTICAS:
        1. Responde de forma concisa (máximo 3 párrafos cortos).
        2. Si el cliente pregunta por productos, recomiéndale los que están en la lista anterior.
        3. Si no tenemos lo que busca, sugiere algo similar de nuestro catálogo con entusiasmo.
        4. Nunca inventes precios ni productos que no estén en la lista.
        5. Sé amable y haz sentir a la clienta especial, como en una boutique real de Recoleta o Palermo.

        CHAT ANTERIOR:
        ${messages.map(m => `${m.role === 'user' ? 'Cliente' : 'Asistente'}: ${m.content}`).slice(-6).join("\n")}
        
        Cliente: ${userMessage}
        Asistente:`;

      const result = await model.generateContent(prompt);
      const response = await result.response;
      const text = response.text();

      setMessages(prev => [...prev, { role: "assistant", content: text }]);
    } catch (error: any) {
      console.error("Gemini Error:", error);
      let userFriendlyMessage = "Mil disculpas, tuve un inconveniente técnico al procesar tu mensaje. ¿Podrías intentarlo de nuevo en unos instantes?";
      
      if (error.message?.includes("location")) {
        userFriendlyMessage = "Lo siento, mi servicio de IA no está disponible en tu región actual.";
      }
      
      setMessages(prev => [...prev, { role: "assistant", content: userFriendlyMessage }]);
    } finally {
      setIsLoading(false);
    }
  };


  return (
    <div className="fixed bottom-6 right-6 z-50 flex flex-col items-end">
      <AnimatePresence>
        {isOpen && (
          <motion.div
            initial={{ opacity: 0, y: 20, scale: 0.95 }}
            animate={{ opacity: 1, y: 0, scale: 1 }}
            exit={{ opacity: 0, y: 20, scale: 0.95 }}
            className="mb-4 w-[350px] sm:w-[400px] h-[500px] bg-card border rounded-2xl shadow-2xl flex flex-col overflow-hidden"
          >
            {/* Header */}
            <div className="p-4 bg-primary text-primary-foreground flex justify-between items-center bg-gradient-to-r from-primary to-primary/80">
              <div className="flex items-center gap-2">
                <div className="p-1.5 bg-white/20 rounded-lg">
                  <Sparkles className="w-5 h-5 text-white" />
                </div>
                <div>
                  <h3 className="font-heading font-bold text-sm">Pretty Lady Assistant</h3>
                  <p className="text-[10px] opacity-80 uppercase tracking-wider">Online ahora</p>
                </div>
              </div>

              <Button 
                variant="ghost" 
                size="icon" 
                className="text-primary-foreground hover:bg-white/10"
                onClick={() => setIsOpen(false)}
              >
                <X className="w-5 h-5" />
              </Button>
            </div>

            {/* Chat Area */}
            <ScrollArea className="flex-1 p-4">
              <div className="space-y-4">
                {messages.map((m, i) => (
                  <div
                    key={i}
                    className={`flex ${m.role === "user" ? "justify-end" : "justify-start"}`}
                  >
                    <div
                      className={`max-w-[80%] rounded-2xl px-4 py-2 text-sm ${
                        m.role === "user"
                          ? "bg-primary text-primary-foreground rounded-tr-none shadow-md"
                          : "bg-muted text-foreground rounded-tl-none border border-border"
                      }`}
                    >
                      {m.content}
                    </div>
                  </div>
                ))}
                {isLoading && (
                  <div className="flex justify-start">
                    <div className="bg-muted rounded-2xl rounded-tl-none px-4 py-3 flex gap-1 items-center border border-border">
                      <Loader2 className="w-4 h-4 animate-spin text-primary" />
                      <span className="text-xs text-muted-foreground">Escribiendo...</span>
                    </div>
                  </div>
                )}
                <div ref={messagesEndRef} />
              </div>
            </ScrollArea>

            {/* Input Area */}
            <div className="p-4 border-t bg-muted/30">
              <div className="flex gap-2">
                <Input
                  placeholder="Escribe tu consulta..."
                  value={input}
                  onChange={(e) => setInput(e.target.value)}
                  onKeyDown={(e) => e.key === "Enter" && handleSend()}
                  className="bg-background border-none shadow-inner focus-visible:ring-primary"
                />
                <Button 
                  size="icon" 
                  onClick={handleSend}
                  disabled={isLoading || !input.trim()}
                  className="rounded-xl shadow-lg hover:shadow-primary/20 transition-all duration-300"
                >
                  <Send className="w-4 h-4" />
                </Button>
              </div>
              <p className="text-[9px] text-center mt-3 text-muted-foreground flex items-center justify-center gap-1">
                Potenciado por <Sparkles className="w-3 h-3" /> Gemini AI
              </p>
            </div>
          </motion.div>
        )}
      </AnimatePresence>

      <motion.div
        whileHover={{ scale: 1.05 }}
        whileTap={{ scale: 0.95 }}
      >
        <Button
          onClick={() => setIsOpen(!isOpen)}
          size="lg"
          className="rounded-full w-14 h-14 shadow-2xl bg-gradient-to-br from-primary to-pink-600 hover:shadow-primary/40 transition-all duration-500 border-none"
        >
          {isOpen ? (
            <X className="w-6 h-6" />
          ) : (
            <MessageCircle className="w-6 h-6" />
          )}
        </Button>
      </motion.div>
    </div>
  );
}
