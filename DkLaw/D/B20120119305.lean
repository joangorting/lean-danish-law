import DkLaw.Basic

namespace DkLaw.D.B20120119305
open DkLaw

def law : Law :=
  ⟨"B20120119305", "/eli/lta/2012/1193", "BEKH",
   "Bekendtgørelse om godkendelse af udenlandske pensionsordninger og pensionsinstitutter og regler om den skattefrie del af udbetalinger", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 6, []⟩ .leaf)) "5" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 7, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "1", 4⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 3", "4", 3⟩, ⟨"§ 3", "1", 4⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 6", "4", 3⟩, ⟨"§ 6, stk. 4", "6", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120119305
