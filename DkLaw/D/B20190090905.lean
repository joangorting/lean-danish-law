import DkLaw.Basic

namespace DkLaw.D.B20190090905
open DkLaw

def law : Law :=
  ⟨"B20190090905", "/eli/lta/2019/909", "BEKH",
   "Bekendtgørelse om ændring i forretningernes fordeling mellem ministrene", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190090905
