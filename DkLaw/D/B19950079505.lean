import DkLaw.Basic

namespace DkLaw.D.B19950079505
open DkLaw

def law : Law :=
  ⟨"B19950079505", "/eli/lta/1995/795", "BEKH",
   "Bekendtgørelse om delegation af udnævnelses- og afskedigelseskompetence til direktøren for Udlændingestyrelsen", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950079505
