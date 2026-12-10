import DkLaw.Basic

namespace DkLaw.D.A20230107129
open DkLaw

def law : Law :=
  ⟨"A20230107129", "/eli/lta/2023/1071", "LBKH",
   "Bekendtgørelse af lov om forbud mod forskelsbehandling på grund af handicap", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ (.node .leaf "9 a" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "9 a", 0⟩, ⟨"§ 6", "5", 1⟩, ⟨"§ 6", "5", 4⟩, ⟨"§ 6", "5", 5⟩, ⟨"§ 7", "5", 1⟩, ⟨"§ 7", "5", 5⟩, ⟨"§ 7", "9 a", 0⟩, ⟨"§ 9 a, stk. 1", "5", 1⟩, ⟨"§ 9 a, stk. 2", "9 a", 1⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 10", "9 a", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 1", "9 a", 0⟩, ⟨"§ 11, stk. 2", "9", 0⟩, ⟨"§ 12", "5", 0⟩, ⟨"§ 12", "6", 0⟩, ⟨"§ 12", "9 a", 0⟩, ⟨"§ 12", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230107129
