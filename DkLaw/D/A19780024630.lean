import DkLaw.Basic

namespace DkLaw.D.A19780024630
open DkLaw

def law : Law :=
  ⟨"A19780024630", "/eli/lta/1978/246", "LOVH",
   "Lov om visse foranstaltninger imod tyveri fra det kgl. bibliotek", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19780024630
