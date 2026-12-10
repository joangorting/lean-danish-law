import DkLaw.Basic

namespace DkLaw.D.B19380022205
open DkLaw

def law : Law :=
  ⟨"B19380022205", "/eli/lta/1938/222", "BEKH",
   "Bekendtgørelse angaaende Indberetninger til Justitsministeriets Kartotek over mortificerede og forældede Massegældsbreve og Aktier.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19380022205
