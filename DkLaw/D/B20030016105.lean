import DkLaw.Basic

namespace DkLaw.D.B20030016105
open DkLaw

def law : Law :=
  ⟨"B20030016105", "/eli/lta/2003/161", "BEKH",
   "Bekendtgørelse om ændringer af landets inddeling i kommuner og amtskommuner", "",
   (.node .leaf "1" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030016105
