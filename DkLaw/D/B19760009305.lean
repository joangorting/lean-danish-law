import DkLaw.Basic

namespace DkLaw.D.B19760009305
open DkLaw

def law : Law :=
  ⟨"B19760009305", "/eli/lta/1976/93", "BEKH",
   "Bekendtgørelse om et særligt mærke til handicappede trafikanter. (* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19760009305
