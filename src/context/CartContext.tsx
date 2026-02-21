
import { createContext, useContext, useEffect, useState, ReactNode } from "react";
import { useQuery, useMutation, useQueryClient } from "@tanstack/react-query";
import { supabase } from "@/integrations/supabase/client";
import { useToast } from "@/hooks/use-toast";

export type CartItem = {
  id: string;
  product_variant_id?: string;
  product_id?: string;
  quantity: number;
  product?: {
    name: string;
    base_price: number;
    image_url?: string;
    slug?: string;
  };
  variant?: {
    id: string;
    size: string;
    color: string;
    price_modifier: number;
    stock?: number;
    product?: {
      name: string;
      image_url?: string;
      base_price: number;
      description?: string;
      slug?: string;
    };
  };
};

type CartContextType = {
  items: CartItem[];
  itemCount: number;
  cartTotal: number;
  total: number; // Alias for cartTotal for compatibility
  isOpen: boolean;
  setIsOpen: (open: boolean) => void;
  addItem: (variantId: string, quantity: number, variantDetails?: any) => Promise<void>;
  removeItem: (itemId: string) => Promise<void>;
  updateQuantity: (itemId: string, quantity: number) => Promise<void>;
  clearCart: () => Promise<void>;
  isLoading: boolean;
  isAuthenticated: boolean;
};

const CartContext = createContext<CartContextType | undefined>(undefined);

export function CartProvider({ children }: { children: ReactNode }) {
  const [isOpen, setIsOpen] = useState(false);
  const [session, setSession] = useState<any>(null);
  const [localItems, setLocalItems] = useState<CartItem[]>([]);
  const [isLocalLoaded, setIsLocalLoaded] = useState(false);
  const { toast } = useToast();
  const queryClient = useQueryClient();

  // Initialize session
  useEffect(() => {
    supabase.auth.getSession().then(({ data: { session } }) => {
      setSession(session);
    });

    const {
      data: { subscription },
    } = supabase.auth.onAuthStateChange((_event, session) => {
      setSession(session);
    });

    return () => subscription.unsubscribe();
  }, []);

  const userId = session?.user?.id;

  // Load local storage
  useEffect(() => {
    const savedCart = localStorage.getItem("cart_items");
    if (savedCart) {
      try {
        setLocalItems(JSON.parse(savedCart));
      } catch (e) {
        console.error("Failed to parse cart from local storage", e);
      }
    }
    setIsLocalLoaded(true);
  }, []);

  // Sync local items to localStorage
  useEffect(() => {
    if (isLocalLoaded) {
      localStorage.setItem("cart_items", JSON.stringify(localItems));
    }
  }, [localItems, isLocalLoaded]);

  // Fetch remote items
  const { data: remoteItems = [], isLoading: isRemoteLoading } = useQuery({
    queryKey: ["cart", userId],
    queryFn: async () => {
      if (!userId) return [];
      
      const { data, error } = await supabase
        .from("cart_items")
        .select(`
          *,
          variant:product_variants (
            *,
            product:products (
              name,
              slug,
              image_url,
              base_price,
              description
            )
          )
        `)
        .order("created_at", { ascending: false });

      if (error) {
        console.error("Error fetching cart:", error);
        throw error;
      }

      return data as CartItem[];
    },
    enabled: !!userId,
  });

  const items = userId ? remoteItems : localItems;
  const isLoading = userId ? isRemoteLoading : !isLocalLoaded;
  const itemCount = items.reduce((acc: number, item: CartItem) => acc + item.quantity, 0);
  
  const cartTotal = items.reduce((acc, item) => {
    const price = (item.variant?.product?.base_price || 0) + (item.variant?.price_modifier || 0);
    return acc + price * item.quantity;
  }, 0);

  // Helper to generate IDs
  const generateId = () => {
    if (typeof crypto !== 'undefined' && crypto.randomUUID) {
      return crypto.randomUUID();
    }
    return Math.random().toString(36).substring(2) + Date.now().toString(36);
  };

  // Add Item
  const addItemMutation = useMutation({
    mutationFn: async ({ variantId, quantity, variantDetails }: { variantId: string; quantity: number, variantDetails?: any }) => {
      if (!userId) {
        setLocalItems(prev => {
          const existingItemIndex = prev.findIndex(item => item.product_variant_id === variantId);
          if (existingItemIndex >= 0) {
            const newItems = [...prev];
            newItems[existingItemIndex] = {
              ...newItems[existingItemIndex],
              quantity: newItems[existingItemIndex].quantity + quantity
            };
            return newItems;
          }
          
          if (!variantDetails) throw new Error("Missing variant details for local cart");
          
          const newItem: CartItem = {
            id: generateId(),
            product_variant_id: variantId,
            quantity,
            variant: variantDetails
          };
          return [...prev, newItem];
        });
        return;
      }

      // Check if item exists
      const { data: existingItems } = await supabase
        .from("cart_items")
        .select("id, quantity")
        .eq("user_id", userId)
        .eq("product_variant_id", variantId)
        .maybeSingle();

      if (existingItems) {
        const { error } = await supabase
          .from("cart_items")
          .update({ quantity: existingItems.quantity + quantity })
          .eq("id", existingItems.id);
        if (error) throw error;
      } else {
        const { error } = await supabase
          .from("cart_items")
          .insert({
            user_id: userId,
            product_variant_id: variantId,
            quantity
          });
        if (error) throw error;
      }
    },
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["cart"] });
      setIsOpen(true);
      toast({
        title: "¡Producto agregado!",
        description: "El producto se agregó al carrito correctamente.",
      });
    },
    onError: (error) => {
      toast({
        title: "Error",
        description: "No se pudo agregar el producto al carrito.",
        variant: "destructive",
      });
      console.error(error);
    },
  });

  // Update Quantity
  const updateQuantityMutation = useMutation({
    mutationFn: async ({ itemId, quantity }: { itemId: string; quantity: number }) => {
      if (quantity <= 0) return;
      
      if (!userId) {
        setLocalItems(prev => 
          prev.map(item => item.id === itemId ? { ...item, quantity } : item)
        );
        return;
      }

      const { error } = await supabase
        .from("cart_items")
        .update({ quantity })
        .eq("id", itemId);

      if (error) throw error;
    },
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["cart"] });
    },
  });

  // Remove Item
  const removeItemMutation = useMutation({
    mutationFn: async (itemId: string) => {
      if (!userId) {
        setLocalItems(prev => prev.filter(item => item.id !== itemId));
        return;
      }

      const { error } = await supabase
        .from("cart_items")
        .delete()
        .eq("id", itemId);

      if (error) throw error;
    },
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["cart"] });
      toast({
        title: "Producto eliminado",
        description: "El producto fue eliminado del carrito.",
      });
    },
  });

  // Clear Cart
  const clearCartMutation = useMutation({
    mutationFn: async () => {
      if (!userId) {
        setLocalItems([]);
        return;
      }

      const { error } = await supabase
        .from("cart_items")
        .delete()
        .eq("user_id", userId);

      if (error) throw error;
    },
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["cart"] });
    },
  });

  return (
    <CartContext.Provider
      value={{
        items,
        itemCount,
        cartTotal,
        total: cartTotal,
        isOpen,
        setIsOpen,
        addItem: async (variantId, quantity, details) => addItemMutation.mutateAsync({ variantId, quantity, variantDetails: details }),
        removeItem: async (itemId) => removeItemMutation.mutateAsync(itemId),
        updateQuantity: async (itemId, quantity) => updateQuantityMutation.mutateAsync({ itemId, quantity }),
        clearCart: async () => clearCartMutation.mutateAsync(),
        isLoading,
        isAuthenticated: !!userId
      }}
    >
      {children}
    </CartContext.Provider>
  );
}

export function useCart() {
  const context = useContext(CartContext);
  if (context === undefined) {
    throw new Error("useCart must be used within a CartProvider");
  }
  return context;
}
