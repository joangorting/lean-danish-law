import DkLaw.Basic

namespace DkLaw.D.B20050005605
open DkLaw

def law : Law :=
  ⟨"B20050005605", "/eli/lta/2005/56", "BEKH",
   "Bekendtgørelse for Grønland om information fra forsikringsselskabet til forsikringstager ved indgåelse af en livsforsikringsaftale", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050005605
