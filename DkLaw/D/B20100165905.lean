import DkLaw.Basic

namespace DkLaw.D.B20100165905
open DkLaw

def law : Law :=
  ⟨"B20100165905", "/eli/lta/2010/1659", "BEKH",
   "Bekendtgørelse om arbejdsskadesikring for personer, der udsendes til midlertidigt arbejde udenfor Grønland", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100165905
