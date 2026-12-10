import DkLaw.Basic

namespace DkLaw.D.B20150007805
open DkLaw

def law : Law :=
  ⟨"B20150007805", "/eli/lta/2015/78", "BEKH",
   "Bekendtgørelse om obligatorisk digital indberetning til Danmarks Statistik", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 1", "6", 4⟩, ⟨"§ 6, stk. 1", "6", 5⟩, ⟨"§ 6, stk. 6", "2", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 11, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150007805
