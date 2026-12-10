import DkLaw.Basic

namespace DkLaw.D.B20010026205
open DkLaw

def law : Law :=
  ⟨"B20010026205", "/eli/lta/2001/262", "BEKH",
   "Bekendtgørelse om ændringer af landets inddeling i kommuner og amtskommuner", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010026205
