import DkLaw.Basic

namespace DkLaw.D.A20190032630
open DkLaw

def law : Law :=
  ⟨"A20190032630", "/eli/lta/2019/326", "LOVH",
   "Lov for Grønland om oplysninger, der skal medsendes ved pengeoverførsler", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20190032630
