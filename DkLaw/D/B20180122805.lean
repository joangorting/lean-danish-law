import DkLaw.Basic

namespace DkLaw.D.B20180122805
open DkLaw

def law : Law :=
  ⟨"B20180122805", "/eli/lta/2018/1228", "BEKH",
   "Bekendtgørelse om undtagelse for at anvende standardformularer ved udstedelse af zootekniske certifikater og om straf for overtrædelse af Europa-Parlamentets og Rådets forordning (EU) nr. 2016/1012 af", "Dyreavlsbekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180122805
