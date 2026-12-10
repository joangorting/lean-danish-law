import DkLaw.Basic

namespace DkLaw.D.B19861400305
open DkLaw

def law : Law :=
  ⟨"B19861400305", "/eli/retsinfo/1986/14003", "BEKH",
   "Bekendtgørelse om Nysted Nor Vildtreservat", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19861400305
