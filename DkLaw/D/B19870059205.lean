import DkLaw.Basic

namespace DkLaw.D.B19870059205
open DkLaw

def law : Law :=
  ⟨"B19870059205", "/eli/lta/1987/592", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse nr. 910 af 17. december 1986 om kvantitativ begrænsning af indførslen af bordservice af porcelæn med oprindelse i Den Tyske Demokratiske Republik (DDR) og", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19870059205
