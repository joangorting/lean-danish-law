import DkLaw.Basic

namespace DkLaw.D.B20180135805
open DkLaw

def law : Law :=
  ⟨"B20180135805", "/eli/lta/2018/1358", "BEKH",
   "Bekendtgørelse om fritagelse af de eksponeringer, som er omfattet af artikel 400, stk. 2, i Europa-Parlamentets og Rådets forordning (EU) nr. 575/2013 af 26. juni 2013 om tilsynsmæssige krav til kredi", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180135805
