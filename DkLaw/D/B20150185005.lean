import DkLaw.Basic

namespace DkLaw.D.B20150185005
open DkLaw

def law : Law :=
  ⟨"B20150185005", "/eli/lta/2015/1850", "BEKH",
   "Bekendtgørelse om tilskud til fastholdelse af vådområder, naturlige vandstandsforhold og lavbundsområder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 7, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 6, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 7, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 7, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 3, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2", "1", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 6", "1", 1⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 5", "11", 2⟩, ⟨"§ 11, stk. 5", "11", 3⟩, ⟨"§ 11, stk. 6", "11", 2⟩, ⟨"§ 11, stk. 6", "11", 3⟩, ⟨"§ 11, stk. 6", "11", 4⟩, ⟨"§ 12", "6", 0⟩, ⟨"§ 14, stk. 1", "21", 2⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 14, stk. 5", "14", 3⟩, ⟨"§ 14, stk. 6", "14", 3⟩, ⟨"§ 15", "16", 2⟩, ⟨"§ 15", "16", 3⟩, ⟨"§ 15", "16", 4⟩, ⟨"§ 15", "16", 5⟩, ⟨"§ 15", "16", 6⟩, ⟨"§ 15", "16", 7⟩, ⟨"§ 16, stk. 7", "16", 4⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19", "17", 0⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 20, stk. 2", "21", 2⟩, ⟨"§ 21, stk. 2", "14", 0⟩, ⟨"§ 21, stk. 3", "4", 1⟩, ⟨"§ 22", "23", 0⟩, ⟨"§ 23, stk. 7", "21", 2⟩, ⟨"§ 25, stk. 1", "21", 3⟩, ⟨"§ 25, stk. 3", "25", 1⟩, ⟨"§ 25, stk. 3", "25", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150185005
