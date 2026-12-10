import DkLaw.Basic

namespace DkLaw.D.B20030064305
open DkLaw

def law : Law :=
  ⟨"B20030064305", "/eli/lta/2003/643", "BEKH",
   "Bekendtgørelse om forberedelseskursus for flygtninge og indvandrere til journalistuddannelserne", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "8", 2⟩, ⟨"§ 5, stk. 2", "8", 2⟩, ⟨"§ 6, stk. 3", "8", 2⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 2", "3", 1⟩, ⟨"§ 8, stk. 2", "4", 2⟩, ⟨"§ 8, stk. 2", "5", 1⟩, ⟨"§ 8, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 2", "6", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20030064305
