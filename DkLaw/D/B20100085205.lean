import DkLaw.Basic

namespace DkLaw.D.B20100085205
open DkLaw

def law : Law :=
  ⟨"B20100085205", "/eli/lta/2010/852", "BEKH",
   "Bekendtgørelse om kommunalbestyrelsens beføjelser ved genopretning af vådområder", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "55", 1⟩, ⟨"§ 1, stk. 1", "55", 2⟩, ⟨"§ 1, stk. 1", "55", 3⟩, ⟨"§ 1, stk. 1", "57", 1⟩, ⟨"§ 1, stk. 1", "59", 0⟩, ⟨"§ 1, stk. 1", "60", 1⟩, ⟨"§ 1, stk. 1", "60", 3⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 3", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 55", "missing_para"⟩, ⟨"§ 1, stk. 1", "§ 55", "missing_para"⟩, ⟨"§ 1, stk. 1", "§ 55", "missing_para"⟩, ⟨"§ 1, stk. 1", "§ 57", "missing_para"⟩, ⟨"§ 1, stk. 1", "§ 59", "missing_para"⟩, ⟨"§ 1, stk. 1", "§ 60", "missing_para"⟩, ⟨"§ 1, stk. 1", "§ 60", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100085205
