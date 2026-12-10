import DkLaw.Basic

namespace DkLaw.D.B19420036005
open DkLaw

def law : Law :=
  ⟨"B19420036005", "/eli/lta/1942/360", "BEKH",
   "Bekendtgørelse angaaende Ændring i Justitsministeriets Bekendtgørelse Nr. 223 af 24. Juni 1938 om Notering af Massegældsbreve.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19420036005
