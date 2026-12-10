import DkLaw.Basic

namespace DkLaw.D.A20220057830
open DkLaw

def law : Law :=
  ⟨"A20220057830", "/eli/lta/2022/578", "LOVH",
   "Lov om afholdelse af folkeafstemning om forslag til lov om Danmarks deltagelse i det europæiske samarbejde om sikkerhed og forsvar ved at afskaffe EU-forsvarsforbeholdet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20220057830
