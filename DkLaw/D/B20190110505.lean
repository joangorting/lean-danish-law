import DkLaw.Basic

namespace DkLaw.D.B20190110505
open DkLaw

def law : Law :=
  ⟨"B20190110505", "/eli/lta/2019/1105", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser vedrørende lov om arbejdsskadesikring og lov om arbejdsskadesikring i Grønland", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190110505
