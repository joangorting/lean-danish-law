import DkLaw.Basic

namespace DkLaw.D.A20080047330
open DkLaw

def law : Law :=
  ⟨"A20080047330", "/eli/lta/2008/473", "LOVH",
   "Lov om skattenedslag for seniorer", "Seniornedslagsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 4, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 1", "4", 4⟩, ⟨"§ 4, stk. 3", "1", 2⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "1", 2⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "4", 3⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "4", 3⟩, ⟨"§ 5, stk. 3", "10", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "3", 0⟩, ⟨"§ 6, stk. 4", "1", 2⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 7, stk. 4", "8", 0⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 4⟩, ⟨"§ 8, stk. 1", "7", 4⟩, ⟨"§ 8, stk. 2", "7", 4⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 3", "7", 3⟩, ⟨"§ 9, stk. 3", "7", 1⟩, ⟨"§ 9, stk. 3", "7", 2⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 9, stk. 5", "3", 0⟩, ⟨"§ 9, stk. 5", "4", 0⟩, ⟨"§ 9, stk. 6", "7", 0⟩, ⟨"§ 9, stk. 6", "8", 0⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 10", "14", 0⟩, ⟨"§ 10", "4", 3⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 2", "7", 0⟩, ⟨"§ 11, stk. 2", "8", 0⟩, ⟨"§ 11, stk. 2", "9", 0⟩, ⟨"§ 11, stk. 2", "30 a", 2⟩, ⟨"§ 11, stk. 2", "30 a", 3⟩, ⟨"§ 11, stk. 2", "30 a", 4⟩, ⟨"§ 12", "2", 2⟩, ⟨"§ 12", "7", 3⟩, ⟨"§ 14", "4", 0⟩, ⟨"§ 14", "6", 0⟩, ⟨"§ 15", "5", 2⟩, ⟨"§ 15", "5", 3⟩, ⟨"§ 16, stk. 1", "3", 0⟩, ⟨"§ 16, stk. 1", "4", 2⟩, ⟨"§ 16, stk. 4", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11, stk. 2", "§ 30 a", "missing_para"⟩, ⟨"§ 11, stk. 2", "§ 30 a", "missing_para"⟩, ⟨"§ 11, stk. 2", "§ 30 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20080047330
