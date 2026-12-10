import DkLaw.Basic

namespace DkLaw.D.B20020092905
open DkLaw

def law : Law :=
  ⟨"B20020092905", "/eli/lta/2002/929", "BEKH",
   "Bekendtgørelse om sammenlægning og spaltning af visse uddannelsesinstitutioner", "Sammenlægningsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 7, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 2⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 2, stk. 6", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 5⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 6, stk. 3", "5", 3⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 5", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 6, stk. 6", "6", 4⟩, ⟨"§ 6, stk. 7", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 5⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9", "1", 1⟩, ⟨"§ 10, stk. 1", "2", 4⟩, ⟨"§ 10, stk. 2", "6", 6⟩, ⟨"§ 11", "1", 3⟩, ⟨"§ 11", "5", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20020092905
