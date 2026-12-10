import DkLaw.Basic

namespace DkLaw.D.B20100021805
open DkLaw

def law : Law :=
  ⟨"B20100021805", "/eli/lta/2010/218", "BEKH",
   "Bekendtgørelse om anvendelsen af ophavsretsloven i forhold til andre lande", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 2", "5", 0⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 10", "2", 0⟩, ⟨"§ 12, stk. 1", "39", 0⟩, ⟨"§ 12, stk. 1", "46 a", 0⟩, ⟨"§ 13", "66", 0⟩, ⟨"§ 13", "39", 0⟩, ⟨"§ 13", "46 a", 0⟩, ⟨"§ 14", "12", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 14", "68", 2⟩, ⟨"§ 16, stk. 1", "12", 0⟩, ⟨"§ 16, stk. 1", "13", 0⟩, ⟨"§ 17, stk. 1", "2", 0⟩, ⟨"§ 17, stk. 1", "5", 0⟩, ⟨"§ 17, stk. 2", "12", 0⟩, ⟨"§ 17, stk. 2", "13", 0⟩, ⟨"§ 17, stk. 2", "15", 0⟩, ⟨"§ 19, stk. 1", "12", 0⟩, ⟨"§ 19, stk. 1", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 12, stk. 1", "§ 39", "missing_para"⟩, ⟨"§ 12, stk. 1", "§ 46 a", "missing_para"⟩, ⟨"§ 13", "§ 66", "missing_para"⟩, ⟨"§ 13", "§ 39", "missing_para"⟩, ⟨"§ 13", "§ 46 a", "missing_para"⟩, ⟨"§ 14", "§ 68", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100021805
