import DkLaw.Basic

namespace DkLaw.D.B20170054305
open DkLaw

def law : Law :=
  ⟨"B20170054305", "/eli/lta/2017/543", "BEKH",
   "Bekendtgørelse om godkendelse af assessorer og sagkyndige i forbindelse med godkendelse af jernbaneinfrastruktur og køretøjer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 3", "2", 0⟩, ⟨"§ 9, stk. 3", "3", 0⟩, ⟨"§ 9, stk. 3", "6", 0⟩, ⟨"§ 9, stk. 3", "8", 0⟩, ⟨"§ 10, stk. 3", "2", 0⟩, ⟨"§ 10, stk. 3", "8", 0⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 3", "11", 0⟩, ⟨"§ 10, stk. 3", "14", 0⟩, ⟨"§ 16, stk. 1", "2", 0⟩, ⟨"§ 16, stk. 1", "8", 0⟩, ⟨"§ 16, stk. 3", "2", 0⟩, ⟨"§ 16, stk. 3", "3", 0⟩, ⟨"§ 16, stk. 3", "6", 0⟩, ⟨"§ 16, stk. 3", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170054305
