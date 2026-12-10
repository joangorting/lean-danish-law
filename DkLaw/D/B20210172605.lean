import DkLaw.Basic

namespace DkLaw.D.B20210172605
open DkLaw

def law : Law :=
  ⟨"B20210172605", "/eli/lta/2021/1726", "BEKH",
   "Bekendtgørelse om minimumsmål for offentlige indkøb af renere køretøjer til vejtransport", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "4", 0⟩, ⟨"§ 5, stk. 4", "2", 0⟩, ⟨"§ 5, stk. 5", "2", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 9, stk. 2", "2", 0⟩, ⟨"§ 9, stk. 3", "2", 0⟩, ⟨"§ 12", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210172605
