import { useEffect } from "react";
import { useNavigate, useSearchParams } from "react-router-dom";
import { Button } from "@/components/ui/button";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { CheckCircle2, Package, Mail, Home } from "lucide-react";
import Header from "@/components/layout/Header";
import Footer from "@/components/layout/Footer";

const OrderConfirmationPage = () => {
  const navigate = useNavigate();
  const [searchParams] = useSearchParams();
  
  const orderId = searchParams.get("orderId") || "PLB-" + Date.now();
  const email = searchParams.get("email") || "";

  useEffect(() => {
    // Clear cart after successful order (already done in checkout but this is backup)
    // Could also trigger analytics here
  }, []);

  return (
    <>
      <Header />
      <div className="min-h-screen bg-background pt-20">
        <div className="container mx-auto px-4 py-16">
          <div className="max-w-2xl mx-auto">
            {/* Success Icon */}
            <div className="flex justify-center mb-8">
              <div className="w-20 h-20 rounded-full bg-green-100 dark:bg-green-900/30 flex items-center justify-center">
                <CheckCircle2 className="h-12 w-12 text-green-600 dark:text-green-400" />
              </div>
            </div>

            {/* Success Message */}
            <div className="text-center mb-8">
              <h1 className="font-heading text-3xl font-bold mb-3">
                ¡Pedido Confirmado!
              </h1>
              <p className="text-muted-foreground text-lg">
                Gracias por tu compra. Tu pedido ha sido procesado exitosamente.
              </p>
            </div>

            {/* Order Details Card */}
            <Card className="mb-6">
              <CardHeader>
                <CardTitle>Detalles del Pedido</CardTitle>
                <CardDescription>Información de tu compra</CardDescription>
              </CardHeader>
              <CardContent className="space-y-4">
                <div className="flex items-start gap-3 p-4 bg-secondary/30 rounded-lg">
                  <Package className="h-5 w-5 text-primary mt-0.5" />
                  <div className="flex-1">
                    <p className="font-medium mb-1">Número de Pedido</p>
                    <p className="text-sm text-muted-foreground">{orderId}</p>
                  </div>
                </div>

                {email && (
                  <div className="flex items-start gap-3 p-4 bg-secondary/30 rounded-lg">
                    <Mail className="h-5 w-5 text-primary mt-0.5" />
                    <div className="flex-1">
                      <p className="font-medium mb-1">Confirmación por Email</p>
                      <p className="text-sm text-muted-foreground">
                        Te enviamos los detalles de tu pedido a <strong>{email}</strong>
                      </p>
                    </div>
                  </div>
                )}

                <div className="flex items-start gap-3 p-4 bg-secondary/30 rounded-lg">
                  <Home className="h-5 w-5 text-primary mt-0.5" />
                  <div className="flex-1">
                    <p className="font-medium mb-1">¿Qué Sigue?</p>
                    <ul className="text-sm text-muted-foreground space-y-1 mt-2">
                      <li>• Prepararemos tu pedido en las próximas 24-48 horas</li>
                      <li>• Recibirás un email con el número de seguimiento</li>
                      <li>• Podés contactarnos si tenés alguna duda</li>
                    </ul>
                  </div>
                </div>
              </CardContent>
            </Card>

            {/* Action Buttons */}
            <div className="flex flex-col sm:flex-row gap-3">
              <Button 
                size="lg" 
                className="flex-1"
                onClick={() => navigate("/")}
              >
                Volver al Inicio
              </Button>
              <Button 
                size="lg" 
                variant="outline"
                className="flex-1"
                onClick={() => navigate("/productos")}
              >
                Seguir Comprando
              </Button>
            </div>

            {/* Help Text */}
            <p className="text-center text-sm text-muted-foreground mt-8">
              ¿Necesitás ayuda con tu pedido?{" "}
              <Button 
                variant="link" 
                className="p-0 h-auto text-sm"
                onClick={() => navigate("/contacto")}
              >
                Contactanos
              </Button>
            </p>
          </div>
        </div>
      </div>
      <Footer />
    </>
  );
};

export default OrderConfirmationPage;
