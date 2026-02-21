import { Toaster } from "@/components/ui/sonner";
import { TooltipProvider } from "@/components/ui/tooltip";
import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import { BrowserRouter, Routes, Route } from "react-router-dom";
import { CartProvider } from "@/context/CartContext";
import { Cart } from "@/components/cart/Cart";
import Index from "./pages/Index";
import CategoryPage from "./pages/CategoryPage";
import ProductsPage from "./pages/ProductsPage";
import NovedadesPage from "./pages/NovedadesPage";
import SalePage from "./pages/SalePage";
import AuthPage from "./pages/AuthPage";
import ContactPage from "./pages/ContactPage";
import FAQPage from "./pages/FAQPage";
import CheckoutPage from "./pages/CheckoutPage";

import OrderConfirmationPage from "./pages/OrderConfirmationPage";
import NotFound from "./pages/NotFound";
import { ChatBot } from "@/components/chat/ChatBot";


const queryClient = new QueryClient();

const App = () => (
  <QueryClientProvider client={queryClient}>
    <TooltipProvider>
      <CartProvider>
        <Toaster />
        <BrowserRouter>
          <Routes>
            <Route path="/" element={<Index />} />
            <Route path="/categoria/:slug" element={<CategoryPage />} />
            <Route path="/productos" element={<ProductsPage />} />
            <Route path="/novedades" element={<NovedadesPage />} />
            <Route path="/sale" element={<SalePage />} />
            <Route path="/auth" element={<AuthPage />} />
            <Route path="/contacto" element={<ContactPage />} />
            <Route path="/ayuda" element={<FAQPage />} />
            <Route path="/checkout" element={<CheckoutPage />} />

            <Route path="/confirmacion" element={<OrderConfirmationPage />} />
            {/* ADD ALL CUSTOM ROUTES ABOVE THE CATCH-ALL "*" ROUTE */}
            <Route path="*" element={<NotFound />} />
          </Routes>
          <Cart />
          <ChatBot />
        </BrowserRouter>
      </CartProvider>
    </TooltipProvider>
  </QueryClientProvider>

);

export default App;
