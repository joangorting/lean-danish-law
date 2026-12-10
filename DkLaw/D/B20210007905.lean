import DkLaw.Basic

namespace DkLaw.D.B20210007905
open DkLaw

def law : Law :=
  ⟨"B20210007905", "/eli/lta/2021/79", "BEKH",
   "Bekendtgørelse om undtagelse af Lindø Port of Odense A/S fra lov om offentlighed i forvaltningen", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210007905
