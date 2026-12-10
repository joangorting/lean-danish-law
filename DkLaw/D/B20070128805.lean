import DkLaw.Basic

namespace DkLaw.D.B20070128805
open DkLaw

def law : Law :=
  ⟨"B20070128805", "/eli/lta/2007/1288", "BEKH",
   "Bekendtgørelse om antallet af ekstrakter i nævningesager, der behandles ved byretterne", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070128805
