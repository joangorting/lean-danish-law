import DkLaw.Basic

namespace DkLaw.D.B20110077005
open DkLaw

def law : Law :=
  ⟨"B20110077005", "/eli/lta/2011/770", "BEKH",
   "Bekendtgørelse om bygningsdrift", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 5, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "151 a", 1⟩, ⟨"§ 5, stk. 2", "151 b", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 2", "§ 151 a", "missing_para"⟩, ⟨"§ 5, stk. 2", "§ 151 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110077005
