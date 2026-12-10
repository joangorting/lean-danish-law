import DkLaw.Basic

namespace DkLaw.D.B18950003005
open DkLaw

def law : Law :=
  ⟨"B18950003005", "/eli/lta/1895/30", "BEKH",
   "Bekendtgørelse angaaende Forandring i Ritualet for Daab og Nadvere m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B18950003005
