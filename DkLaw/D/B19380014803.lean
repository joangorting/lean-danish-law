import DkLaw.Basic

namespace DkLaw.D.B19380014803
open DkLaw

def law : Law :=
  ⟨"B19380014803", "/eli/lta/1938/148", "ANDH",
   "Anordning om Anerkendelse af Domme afsagte i Tyskland.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19380014803
