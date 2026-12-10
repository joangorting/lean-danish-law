import DkLaw.Basic

namespace DkLaw.D.B19990047005
open DkLaw

def law : Law :=
  ⟨"B19990047005", "/eli/lta/1999/470", "BEKH",
   "Bekendtgørelse om udnævnelse og afskedigelse af tjenestemænd i lønramme 1-35 i Domstolsstyrelsen, i Procesbevillingsnævnet samt ved domstolene", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990047005
