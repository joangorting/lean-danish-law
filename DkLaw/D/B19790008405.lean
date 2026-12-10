import DkLaw.Basic

namespace DkLaw.D.B19790008405
open DkLaw

def law : Law :=
  ⟨"B19790008405", "/eli/lta/1979/84", "BEKH",
   "Bekendtgørelse vedrørende lov om Arbejdsmarkedets Tillægspension (Om udpegning af visse medlemmer af repræsentantskabet)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19790008405
