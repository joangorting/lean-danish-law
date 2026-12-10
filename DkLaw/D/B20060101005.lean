import DkLaw.Basic

namespace DkLaw.D.B20060101005
open DkLaw

def law : Law :=
  ⟨"B20060101005", "/eli/lta/2006/1010", "BEKH",
   "Bekendtgørelse om undtagelse fra besætningslovens krav om dansk indfødsret for skibsførere i handelsskibe og fiskeskibe (Adgang for skibsførere fra EU og EØS)", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060101005
