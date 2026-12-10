import DkLaw.Basic

namespace DkLaw.D.B20150137505
open DkLaw

def law : Law :=
  ⟨"B20150137505", "/eli/lta/2015/1375", "BEKH",
   "Bekendtgørelse om særbidrag for særligt forurenet spildevand", "Særbidragsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "5", 2⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "6", 1⟩, ⟨"§ 5, stk. 2", "6", 2⟩, ⟨"§ 5, stk. 2", "6", 3⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "4", 1⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "6", 1⟩, ⟨"§ 7", "6", 3⟩, ⟨"§ 7", "6", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150137505
