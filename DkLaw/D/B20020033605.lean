import DkLaw.Basic

namespace DkLaw.D.B20020033605
open DkLaw

def law : Law :=
  ⟨"B20020033605", "/eli/lta/2002/336", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om undtagelse af dokumenter om kommunale myndigheders indkøbsaftaler fra aktindsigt efter lov om offentlighed i forvaltningen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020033605
