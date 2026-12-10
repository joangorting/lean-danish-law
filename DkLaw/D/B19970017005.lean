import DkLaw.Basic

namespace DkLaw.D.B19970017005
open DkLaw

def law : Law :=
  ⟨"B19970017005", "/eli/lta/1997/170", "BEKH",
   "Bekendtgørelse om ophævelse af Bekendtgørelse angående Kirkebøgernes Førelse m.m. i de sønderjydske Landsdele", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970017005
