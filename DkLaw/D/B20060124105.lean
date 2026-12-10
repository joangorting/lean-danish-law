import DkLaw.Basic

namespace DkLaw.D.B20060124105
open DkLaw

def law : Law :=
  ⟨"B20060124105", "/eli/lta/2006/1241", "BEKH",
   "Bekendtgørelse om godkendelse af Oplysningsforbundenes Fællesråds regler for fordeling af midler til de landsdækkende oplysningsforbund m.fl.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060124105
