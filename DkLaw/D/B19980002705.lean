import DkLaw.Basic

namespace DkLaw.D.B19980002705
open DkLaw

def law : Law :=
  ⟨"B19980002705", "/eli/lta/1998/27", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområde (Spørgsmål vedrørende et videnskabsetisk komitesystem og behandling af biomedicinske forskningsprojekter)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19980002705
