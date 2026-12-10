import DkLaw.Basic

namespace DkLaw.D.B20190107805
open DkLaw

def law : Law :=
  ⟨"B20190107805", "/eli/lta/2019/1078", "BEKH",
   "Bekendtgørelse om patientrådgivere", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 3⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 15, stk. 3", "8", 0⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 17, stk. 2", "5", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 5", "17", 1⟩, ⟨"§ 17, stk. 5", "17", 2⟩, ⟨"§ 18, stk. 1", "17", 1⟩, ⟨"§ 18, stk. 1", "17", 2⟩, ⟨"§ 18, stk. 2", "17", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190107805
