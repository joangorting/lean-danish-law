import DkLaw.Basic

namespace DkLaw.D.B20170165205
open DkLaw

def law : Law :=
  ⟨"B20170165205", "/eli/lta/2017/1652", "BEKH",
   "Bekendtgørelse om udsætning af vildt, jagtmåder og jagtredskaber", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "1", 2⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "1", 2⟩, ⟨"§ 14, stk. 4", "14", 2⟩, ⟨"§ 15, stk. 1", "14", 5⟩, ⟨"§ 16, stk. 1", "14", 5⟩, ⟨"§ 17", "16", 1⟩, ⟨"§ 17", "16", 2⟩, ⟨"§ 17", "16", 3⟩, ⟨"§ 19, stk. 1", "1", 1⟩, ⟨"§ 19, stk. 1", "2", 0⟩, ⟨"§ 19, stk. 1", "5", 0⟩, ⟨"§ 19, stk. 1", "6", 1⟩, ⟨"§ 19, stk. 1", "6", 2⟩, ⟨"§ 19, stk. 1", "7", 1⟩, ⟨"§ 19, stk. 1", "8", 0⟩, ⟨"§ 19, stk. 1", "11", 0⟩, ⟨"§ 19, stk. 1", "12", 0⟩, ⟨"§ 19, stk. 1", "13", 0⟩, ⟨"§ 19, stk. 1", "14", 1⟩, ⟨"§ 19, stk. 1", "14", 2⟩, ⟨"§ 19, stk. 1", "14", 3⟩, ⟨"§ 19, stk. 1", "14", 5⟩, ⟨"§ 19, stk. 1", "14", 6⟩, ⟨"§ 19, stk. 1", "15", 2⟩, ⟨"§ 20, stk. 2", "12", 0⟩, ⟨"§ 20, stk. 2", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170165205
