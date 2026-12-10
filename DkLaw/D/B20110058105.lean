import DkLaw.Basic

namespace DkLaw.D.B20110058105
open DkLaw

def law : Law :=
  ⟨"B20110058105", "/eli/lta/2011/581", "BEKH",
   "Bekendtgørelse om kommunernes indberetning af oplysninger om børns sundhed til Sundhedsstyrelsen", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110058105
