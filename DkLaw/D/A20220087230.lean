import DkLaw.Basic

namespace DkLaw.D.A20220087230
open DkLaw

def law : Law :=
  ⟨"A20220087230", "/eli/lta/2022/872", "LOVH",
   "Lov om delvis undtagelse af den uafhængige taskforce om reder-, ejer- og forsikringsforholdene vedrørende »Scandinavian Star« fra reglerne i lov om offentlighed i forvaltningen m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20220087230
