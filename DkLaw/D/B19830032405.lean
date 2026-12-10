import DkLaw.Basic

namespace DkLaw.D.B19830032405
open DkLaw

def law : Law :=
  ⟨"B19830032405", "/eli/lta/1983/324", "BEKH",
   "Bekendtgørelse om frist for indsendelse af dispensationsansøgning i henhold til lov om sommerhuse og campering m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19830032405
