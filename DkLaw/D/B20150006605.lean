import DkLaw.Basic

namespace DkLaw.D.B20150006605
open DkLaw

def law : Law :=
  ⟨"B20150006605", "/eli/lta/2015/66", "BEKH",
   "Bekendtgørelse om visse dele af Søfartsstyrelsens ansvar for overholdelse og håndhævelse af konventionen om søfarendes arbejdsforhold", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150006605
