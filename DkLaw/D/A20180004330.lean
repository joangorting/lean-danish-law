import DkLaw.Basic

namespace DkLaw.D.A20180004330
open DkLaw

def law : Law :=
  ⟨"A20180004330", "/eli/lta/2018/43", "LOVH",
   "Lov om udstykning og salg af statslige arealer med campingpladser", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20180004330
