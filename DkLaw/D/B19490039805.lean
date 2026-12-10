import DkLaw.Basic

namespace DkLaw.D.B19490039805
open DkLaw

def law : Law :=
  ⟨"B19490039805", "/eli/lta/1949/398", "BEKH",
   "Bekendtgørelse om visse til militæret knyttede personers henhøren til Holmens og Garnisons sognes menigheder i København", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19490039805
