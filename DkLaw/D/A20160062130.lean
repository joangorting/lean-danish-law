import DkLaw.Basic

namespace DkLaw.D.A20160062130
open DkLaw

def law : Law :=
  ⟨"A20160062130", "/eli/lta/2016/621", "LOVH",
   "Lov for Grønland om kontrol med den fredelige udnyttelse af nukleart materiale", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 8, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 10, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 2", "6", 0⟩, ⟨"§ 3, stk. 2", "8", 0⟩, ⟨"§ 3, stk. 3", "4", 1⟩, ⟨"§ 3, stk. 3", "4", 2⟩, ⟨"§ 3, stk. 3", "4", 3⟩, ⟨"§ 3, stk. 3", "4", 4⟩, ⟨"§ 3, stk. 3", "4", 5⟩, ⟨"§ 3, stk. 3", "5", 1⟩, ⟨"§ 3, stk. 3", "5", 2⟩, ⟨"§ 3, stk. 3", "5", 3⟩, ⟨"§ 3, stk. 3", "5", 4⟩, ⟨"§ 3, stk. 3", "6", 1⟩, ⟨"§ 3, stk. 3", "8", 1⟩, ⟨"§ 3, stk. 3", "8", 3⟩, ⟨"§ 3, stk. 3", "8", 4⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 7", "3", 3⟩, ⟨"§ 4, stk. 7", "4", 1⟩, ⟨"§ 4, stk. 7", "4", 2⟩, ⟨"§ 4, stk. 7", "4", 3⟩, ⟨"§ 4, stk. 7", "4", 4⟩, ⟨"§ 4, stk. 7", "4", 5⟩, ⟨"§ 4, stk. 8", "4", 1⟩, ⟨"§ 4, stk. 8", "4", 2⟩, ⟨"§ 4, stk. 8", "4", 3⟩, ⟨"§ 4, stk. 8", "4", 4⟩, ⟨"§ 4, stk. 8", "4", 5⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 2", "4", 2⟩, ⟨"§ 5, stk. 3", "4", 3⟩, ⟨"§ 5, stk. 4", "4", 1⟩, ⟨"§ 5, stk. 4", "4", 2⟩, ⟨"§ 5, stk. 4", "4", 3⟩, ⟨"§ 5, stk. 5", "3", 3⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 5, stk. 6", "5", 2⟩, ⟨"§ 5, stk. 6", "5", 3⟩, ⟨"§ 5, stk. 6", "5", 4⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 1", "4", 2⟩, ⟨"§ 6, stk. 1", "4", 3⟩, ⟨"§ 6, stk. 1", "4", 4⟩, ⟨"§ 6, stk. 1", "4", 5⟩, ⟨"§ 6, stk. 1", "4", 8⟩, ⟨"§ 6, stk. 1", "5", 6⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "2", 2⟩, ⟨"§ 7", "4", 8⟩, ⟨"§ 7", "5", 6⟩, ⟨"§ 8, stk. 1", "6", 1⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 8, stk. 4", "6", 1⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 8, stk. 5", "6", 1⟩, ⟨"§ 8, stk. 6", "4", 1⟩, ⟨"§ 8, stk. 6", "4", 3⟩, ⟨"§ 8, stk. 6", "4", 2⟩, ⟨"§ 8, stk. 7", "8", 5⟩, ⟨"§ 8, stk. 7", "8", 6⟩, ⟨"§ 8, stk. 8", "9", 0⟩, ⟨"§ 8, stk. 8", "8", 1⟩, ⟨"§ 8, stk. 8", "8", 3⟩, ⟨"§ 8, stk. 8", "8", 4⟩, ⟨"§ 8, stk. 9", "8", 5⟩, ⟨"§ 8, stk. 9", "8", 6⟩, ⟨"§ 9", "3", 3⟩, ⟨"§ 9", "8", 8⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 1", "6", 1⟩, ⟨"§ 11, stk. 1", "8", 2⟩, ⟨"§ 11, stk. 1", "8", 3⟩, ⟨"§ 11, stk. 1", "8", 4⟩, ⟨"§ 11, stk. 1", "8", 5⟩, ⟨"§ 11, stk. 1", "8", 6⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20160062130
