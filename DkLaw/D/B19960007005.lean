import DkLaw.Basic

namespace DkLaw.D.B19960007005
open DkLaw

def law : Law :=
  ⟨"B19960007005", "/eli/lta/1996/70", "BEKH",
   "Bekendtgørelse om anvendelse af lov om EF-domskonventionen m.v. på konventionen af 16. september 1988 om retternes kompetence og om fuldbyrdelse af retsafgørelser i borgerlige sager, herunder handelss", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960007005
