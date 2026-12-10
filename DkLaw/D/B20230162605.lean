import DkLaw.Basic

namespace DkLaw.D.B20230162605
open DkLaw

def law : Law :=
  ⟨"B20230162605", "/eli/lta/2023/1626", "BEKH",
   "Bekendtgørelse om gravearbejder i offentlige vejarealer og private fællesveje på landet samt i byer og bymæssige områder", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "8", 0⟩, ⟨"§ 1, stk. 3", "9", 0⟩, ⟨"§ 2", "1", 1⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 7", "9", 4⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 4", "9", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 1", "9", 2⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 4", "1", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 2", "8", 0⟩, ⟨"§ 10, stk. 2", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230162605
