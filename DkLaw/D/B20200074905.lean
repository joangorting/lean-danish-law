import DkLaw.Basic

namespace DkLaw.D.B20200074905
open DkLaw

def law : Law :=
  ⟨"B20200074905", "/eli/lta/2020/749", "BEKH",
   "Bekendtgørelse om beviskrav til førere af visse motordrevne fritidsfartøjer med en skroglængde under 15 meter (speedbådsførerbekendtgørelsen)", "Speedbådsførerbekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 2", "4", 1⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200074905
