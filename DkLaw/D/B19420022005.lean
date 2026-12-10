import DkLaw.Basic

namespace DkLaw.D.B19420022005
open DkLaw

def law : Law :=
  ⟨"B19420022005", "/eli/lta/1942/220", "BEKH",
   "Bekendtgørelse om Fredning af Dyrelivet paa Ølene i Østermarie Kommune paa Bornholm.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19420022005
