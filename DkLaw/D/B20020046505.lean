import DkLaw.Basic

namespace DkLaw.D.B20020046505
open DkLaw

def law : Law :=
  ⟨"B20020046505", "/eli/lta/2002/465", "BEKH",
   "Bekendtgørelse om ændring af tonnagegrænser for fiskeskibe og fritidsfartøjer i besætningsloven", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020046505
