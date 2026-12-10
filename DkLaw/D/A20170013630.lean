import DkLaw.Basic

namespace DkLaw.D.A20170013630
open DkLaw

def law : Law :=
  ⟨"A20170013630", "/eli/lta/2017/136", "LOVH",
   "Adresseloven", "Adresseloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 6, []⟩ .leaf) "14" ⟨"active", 6, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 5, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 4, stk. 2", "3", 4⟩, ⟨"§ 7, stk. 6", "7", 1⟩, ⟨"§ 7, stk. 6", "7", 2⟩, ⟨"§ 9, stk. 2", "7", 5⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 9, stk. 5", "3", 2⟩, ⟨"§ 9, stk. 5", "3", 4⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 5", "13", 1⟩, ⟨"§ 13, stk. 6", "13", 1⟩, ⟨"§ 13, stk. 6", "13", 2⟩, ⟨"§ 14, stk. 6", "14", 2⟩, ⟨"§ 14, stk. 6", "14", 3⟩, ⟨"§ 14, stk. 6", "14", 4⟩, ⟨"§ 15", "14", 2⟩, ⟨"§ 15", "14", 3⟩, ⟨"§ 15", "14", 4⟩, ⟨"§ 15", "14", 6⟩, ⟨"§ 16, stk. 1", "14", 2⟩, ⟨"§ 16, stk. 1", "14", 3⟩, ⟨"§ 16, stk. 1", "14", 4⟩, ⟨"§ 17, stk. 1", "12", 3⟩, ⟨"§ 18, stk. 5", "18", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20, stk. 1", "8", 1⟩, ⟨"§ 20, stk. 1", "9", 1⟩, ⟨"§ 20, stk. 1", "9", 2⟩, ⟨"§ 20, stk. 1", "9", 4⟩, ⟨"§ 20, stk. 1", "9", 5⟩, ⟨"§ 21, stk. 2", "12", 0⟩, ⟨"§ 21, stk. 2", "13", 0⟩, ⟨"§ 21, stk. 2", "22", 0⟩, ⟨"§ 21, stk. 2", "24", 0⟩, ⟨"§ 25", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170013630
