import DkLaw.Basic

namespace DkLaw.D.B20070021805
open DkLaw

def law : Law :=
  ⟨"B20070021805", "/eli/lta/2007/218", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse nr. 752 af 25. juli 2005 om nedsættelse af og forretningsorden for nævnet nedsat i medfør af § 11, stk. 1, i lov om opkrævning og inddrivelse af visse for", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070021805
