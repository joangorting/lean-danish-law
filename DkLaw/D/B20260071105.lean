import DkLaw.Basic

namespace DkLaw.D.B20260071105
open DkLaw

def law : Law :=
  ⟨"B20260071105", "/eli/lta/2026/711", "BEKH",
   "Bekendtgørelse for Grønland om virkning for Grønlands Fængsler og domstolene af anordning om ikrafttræden for Grønland af lov om retshåndhævende myndigheders behandling af personoplysninger", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260071105
