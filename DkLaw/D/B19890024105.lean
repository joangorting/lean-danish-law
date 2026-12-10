import DkLaw.Basic

namespace DkLaw.D.B19890024105
open DkLaw

def law : Law :=
  ⟨"B19890024105", "/eli/lta/1989/241", "BEKH",
   "Bekendtgørelse om regulering af de i landbrugslovens § 13, stk. 3, nr. 2, og § 16, stk. 3, omhandlede beløbsgrænser", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19890024105
