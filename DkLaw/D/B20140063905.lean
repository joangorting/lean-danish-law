import DkLaw.Basic

namespace DkLaw.D.B20140063905
open DkLaw

def law : Law :=
  ⟨"B20140063905", "/eli/lta/2014/639", "BEKH",
   "Bekendtgørelse om gennemførelse af Europa-Parlamentets og Rådets forordning om ændring af den omarbejdede Bruxelles I-forordning med hensyn til de regler, der skal anvendes for så vidt angår den fælle", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140063905
