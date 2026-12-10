import DkLaw.Basic

namespace DkLaw.D.B20100008405
open DkLaw

def law : Law :=
  ⟨"B20100008405", "/eli/lta/2010/84", "BEKH",
   "Bekendtgørelse om frit valg-ordninger i konkurs", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100008405
