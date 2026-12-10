import DkLaw.Basic

namespace DkLaw.D.B20130106905
open DkLaw

def law : Law :=
  ⟨"B20130106905", "/eli/lta/2013/1069", "BEKH",
   "Bekendtgørelse om spiritussejlads i grønlandske farvande med motordrevne fritidsfartøjer", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130106905
