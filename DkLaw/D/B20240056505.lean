import DkLaw.Basic

namespace DkLaw.D.B20240056505
open DkLaw

def law : Law :=
  ⟨"B20240056505", "/eli/lta/2024/565", "BEKH",
   "Bekendtgørelse om sikring efter lov om arbejdsskadesikring for børn og unge i døgnophold efter barnets lov", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240056505
