import DkLaw.Basic

namespace DkLaw.D.B19990002105
open DkLaw

def law : Law :=
  ⟨"B19990002105", "/eli/lta/1999/21", "BEKH",
   "Bekendtgørelse om opkrævning af gebyr for levering af kopier af dødsattester og anmeldelser til Cancerregistret", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990002105
