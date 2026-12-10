import DkLaw.Basic

namespace DkLaw.D.B19470022605
open DkLaw

def law : Law :=
  ⟨"B19470022605", "/eli/lta/1947/226", "BEKH",
   "Bekendtgørelse om Fredning af Forstranden Øst og Vest for Hirtshals", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19470022605
