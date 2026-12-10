import DkLaw.Basic

namespace DkLaw.D.B19920055005
open DkLaw

def law : Law :=
  ⟨"B19920055005", "/eli/lta/1992/550", "BEKH",
   "Bekendtgørelse om ophævelse af diverse bekendtgørelser udstedt i henhold til lov om naturfredning m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920055005
