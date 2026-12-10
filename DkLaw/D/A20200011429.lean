import DkLaw.Basic

namespace DkLaw.D.A20200011429
open DkLaw

def law : Law :=
  ⟨"A20200011429", "/eli/lta/2020/114", "LBKH",
   "Bekendtgørelse af lov om Landdistriktsfonden", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "11 a" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "13 a" ⟨"active", 2, []⟩ (.node .leaf "14" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 11, stk. 3", "2", 0⟩, ⟨"§ 11 a, stk. 1", "3", 1⟩, ⟨"§ 12, stk. 1", "9", 1⟩, ⟨"§ 12, stk. 1", "9", 2⟩, ⟨"§ 13, stk. 4", "9", 1⟩, ⟨"§ 13, stk. 4", "9", 2⟩, ⟨"§ 13, stk. 4", "9", 3⟩, ⟨"§ 13, stk. 4", "9", 4⟩, ⟨"§ 13, stk. 4", "2", 0⟩, ⟨"§ 13, stk. 5", "12", 0⟩, ⟨"§ 13, stk. 5", "13", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200011429
