import DkLaw.Basic

namespace DkLaw.D.B19980005605
open DkLaw

def law : Law :=
  ⟨"B19980005605", "/eli/lta/1998/56", "BEKH",
   "Bekendtgørelse om aconto-overførsel af midlertidig pensionsopsparing fra de statslige told- og skattemyndigheder til Arbejdsmarkedets Tillægspension", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19980005605
