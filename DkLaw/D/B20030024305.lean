import DkLaw.Basic

namespace DkLaw.D.B20030024305
open DkLaw

def law : Law :=
  ⟨"B20030024305", "/eli/lta/2003/243", "BEKH",
   "Bekendtgørelse for Færøerne om efterstillet kapital i fondsmæglerselskaber", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030024305
