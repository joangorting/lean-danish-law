import DkLaw.Basic

namespace DkLaw.D.B19690002003
open DkLaw

def law : Law :=
  ⟨"B19690002003", "/eli/lta/1969/20", "ANDH",
   "Anordning, hvorefter visse bestemmelser i lov om dansk indfødsret finder anvendelse i forhold til Finland, Norge og Sverige.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19690002003
