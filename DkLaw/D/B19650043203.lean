import DkLaw.Basic

namespace DkLaw.D.B19650043203
open DkLaw

def law : Law :=
  ⟨"B19650043203", "/eli/lta/1965/432", "ANDH",
   "Anordning om anerkendelse og fuldbyrdelse af afgørelser om underholdsbidrag i henhold til Haagerkonventionen af 15. april 1958 om underholdspligt over for børn.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19650043203
