import DkLaw.Basic

namespace DkLaw.D.B20140145105
open DkLaw

def law : Law :=
  ⟨"B20140145105", "/eli/lta/2014/1451", "BEKH",
   "Bekendtgørelse om oplysningspligt for modtagere af HNS-stoffer transporteret i bulk i skib", "",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "212", 0⟩, ⟨"§ 2, stk. 2", "1", 2⟩, ⟨"§ 2, stk. 4", "2", 4⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 4", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 4", "§ 212", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140145105
