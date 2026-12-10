import DkLaw.Basic

namespace DkLaw.D.A20210034729
open DkLaw

def law : Law :=
  ⟨"A20210034729", "/eli/lta/2021/347", "LBKH",
   "Bekendtgørelse af lov om mekanismer til bilæggelse af skattetvister i Den Europæiske Union", "Skattetvistbilæggelsesloven",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20210034729
