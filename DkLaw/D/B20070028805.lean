import DkLaw.Basic

namespace DkLaw.D.B20070028805
open DkLaw

def law : Law :=
  ⟨"B20070028805", "/eli/lta/2007/288", "BEKH",
   "Bekendtgørelse for Færøerne om godkendelse som adoptant", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070028805
